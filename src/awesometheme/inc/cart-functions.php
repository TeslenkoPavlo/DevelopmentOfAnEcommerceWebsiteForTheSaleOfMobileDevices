<?php
/**
 * Cart Functions - робота з кошиком через сесії та прив'язка до профілю
 */

// Запуск сесії
function awesometheme_start_session() {
    if ( session_status() === PHP_SESSION_NONE ) {
        // Перевіряємо чи headers ще не відправлені
        if ( ! headers_sent() ) {
            session_start();
        }
    }
}
add_action( 'init', 'awesometheme_start_session', 1 );

/**
 * Завантажити кошик користувача при логіні
 * Повністю замінюємо сесію кошиком користувача (не об'єднуємо)
 */
function awesometheme_sync_cart_on_login( $user_login, $user ) {
    if ( session_status() === PHP_SESSION_NONE && ! headers_sent() ) {
        session_start();
    }

    // Очищаємо поточну сесію кошика (щоб не залишалися товари попереднього користувача)
    $_SESSION['cart'] = array();

    // Очищаємо промокод з сесії
    if ( isset( $_SESSION['applied_promo'] ) ) {
        unset( $_SESSION['applied_promo'] );
    }

    // Очищаємо wishlist з сесії
    if ( isset( $_SESSION['wishlist'] ) ) {
        unset( $_SESSION['wishlist'] );
    }

    // Завантажуємо збережений кошик користувача з бази
    $saved_cart = get_user_meta( $user->ID, 'user_cart', true );

    if ( ! empty( $saved_cart ) && is_array( $saved_cart ) ) {
        $_SESSION['cart'] = $saved_cart;
    }

    // Wishlist завантажується автоматично через get_user_meta в awesometheme_get_wishlist()
}
add_action( 'wp_login', 'awesometheme_sync_cart_on_login', 10, 2 );

/**
 * Зберегти кошик та очистити сесію при логауті
 */
function awesometheme_save_cart_on_logout() {
    if ( session_status() === PHP_SESSION_NONE && ! headers_sent() ) {
        session_start();
    }

    $user_id = get_current_user_id();

    // Зберігаємо кошик користувача в базу
    if ( $user_id && isset( $_SESSION['cart'] ) ) {
        update_user_meta( $user_id, 'user_cart', $_SESSION['cart'] );
    }

    // Очищаємо сесію кошика (щоб наступний користувач не бачив ці товари)
    $_SESSION['cart'] = array();

    // Очищаємо промокод
    if ( isset( $_SESSION['applied_promo'] ) ) {
        unset( $_SESSION['applied_promo'] );
    }

    // Очищаємо wishlist з сесії
    if ( isset( $_SESSION['wishlist'] ) ) {
        unset( $_SESSION['wishlist'] );
    }
}
add_action( 'wp_logout', 'awesometheme_save_cart_on_logout' );

/**
 * Зберегти кошик в базу для залогіненого користувача
 */
function awesometheme_save_user_cart() {
    if ( is_user_logged_in() ) {
        $user_id = get_current_user_id();
        $cart = isset( $_SESSION['cart'] ) ? $_SESSION['cart'] : array();
        update_user_meta( $user_id, 'user_cart', $cart );
    }
}

/**
 * Отримати кошик
 */
function awesometheme_get_cart() {
    return isset( $_SESSION['cart'] ) ? $_SESSION['cart'] : array();
}

/**
 * Додати товар до кошика
 */
function awesometheme_add_to_cart( $product_id, $quantity = 1 ) {
    if ( !isset( $_SESSION['cart'] ) ) {
        $_SESSION['cart'] = array();
    }

    // Обмеження кількості - максимум 10
    $quantity = min( $quantity, 10 );

    if ( isset( $_SESSION['cart'][ $product_id ] ) ) {
        $_SESSION['cart'][ $product_id ] += $quantity;
        // Обмежуємо загальну кількість до 10
        $_SESSION['cart'][ $product_id ] = min( $_SESSION['cart'][ $product_id ], 10 );
    } else {
        $_SESSION['cart'][ $product_id ] = $quantity;
    }

    // Зберігаємо в базу для залогіненого користувача
    awesometheme_save_user_cart();

    return true;
}

/**
 * Видалити товар з кошика
 */
function awesometheme_remove_from_cart( $product_id ) {
    if ( isset( $_SESSION['cart'][ $product_id ] ) ) {
        unset( $_SESSION['cart'][ $product_id ] );
    }

    // Якщо кошик порожній після видалення - видаляємо промокод
    if ( empty( $_SESSION['cart'] ) ) {
        awesometheme_remove_promo_code();
    }

    // Зберігаємо в базу для залогіненого користувача
    awesometheme_save_user_cart();

    return true;
}

/**
 * Оновити кількість товару
 */
function awesometheme_update_cart_quantity( $product_id, $quantity ) {
    if ( $quantity <= 0 ) {
        return awesometheme_remove_from_cart( $product_id );
    }
    // Обмеження кількості - максимум 10
    $quantity = min( $quantity, 10 );
    $_SESSION['cart'][ $product_id ] = $quantity;

    // Зберігаємо в базу для залогіненого користувача
    awesometheme_save_user_cart();

    return true;
}

/**
 * Очистити кошик
 */
function awesometheme_clear_cart() {
    $_SESSION['cart'] = array();
    // Видаляємо промокод при очищенні кошика
    awesometheme_remove_promo_code();

    // Очищаємо кошик в базі для залогіненого користувача
    if ( is_user_logged_in() ) {
        delete_user_meta( get_current_user_id(), 'user_cart' );
    }

    return true;
}

/**
 * Отримати кількість товарів у кошику
 */
function awesometheme_get_cart_count() {
    $cart = awesometheme_get_cart();
    return array_sum( $cart );
}

/**
 * Отримати загальну суму кошика
 */
function awesometheme_get_cart_total() {
    $cart = awesometheme_get_cart();
    $total = 0;

    foreach ( $cart as $product_id => $quantity ) {
        $price = get_field( 'price', $product_id );
        if ( $price ) {
            $total += floatval( $price ) * $quantity;
        }
    }

    return $total;
}

/**
 * AJAX обробник для додавання до кошика
 */
function awesometheme_ajax_add_to_cart() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $product_id = isset( $_POST['product_id'] ) ? intval( $_POST['product_id'] ) : 0;
    $quantity = isset( $_POST['quantity'] ) ? intval( $_POST['quantity'] ) : 1;

    if ( $product_id > 0 ) {
        awesometheme_add_to_cart( $product_id, $quantity );
        wp_send_json_success( array(
            'count' => awesometheme_get_cart_count(),
            'total' => awesometheme_get_cart_total(),
            'message' => 'Товар додано до кошика!'
        ));
    } else {
        wp_send_json_error( 'Невірний ID товару' );
    }
}
add_action( 'wp_ajax_add_to_cart', 'awesometheme_ajax_add_to_cart' );
add_action( 'wp_ajax_nopriv_add_to_cart', 'awesometheme_ajax_add_to_cart' );

/**
 * AJAX обробник для видалення з кошика
 */
function awesometheme_ajax_remove_from_cart() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $product_id = isset( $_POST['product_id'] ) ? intval( $_POST['product_id'] ) : 0;

    if ( $product_id > 0 ) {
        awesometheme_remove_from_cart( $product_id );

        $cart_total = awesometheme_get_cart_total();
        $promo_discount = awesometheme_get_promo_discount();
        $final_total = awesometheme_get_cart_final_total();
        $applied_promo = awesometheme_get_applied_promo();

        $response = array(
            'count'          => awesometheme_get_cart_count(),
            'total'          => $cart_total,
            'promo_discount' => $promo_discount,
            'final_total'    => $final_total,
            'has_promo'      => ! empty( $applied_promo ),
        );

        // Якщо є застосований промокод, додаємо інформацію про нього
        if ( ! empty( $applied_promo ) ) {
            $response['promo_code'] = $applied_promo['code'];
            $response['discount_text'] = $applied_promo['discount_text'];
            $response['discount_amount'] = number_format( $promo_discount, 2 );
            $response['new_total'] = number_format( $final_total, 2 );
        }

        wp_send_json_success( $response );
    } else {
        wp_send_json_error( 'Невірний ID товару' );
    }
}
add_action( 'wp_ajax_remove_from_cart', 'awesometheme_ajax_remove_from_cart' );
add_action( 'wp_ajax_nopriv_remove_from_cart', 'awesometheme_ajax_remove_from_cart' );

/**
 * AJAX обробник для оновлення кількості
 */
function awesometheme_ajax_update_cart() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $product_id = isset( $_POST['product_id'] ) ? intval( $_POST['product_id'] ) : 0;
    $quantity = isset( $_POST['quantity'] ) ? intval( $_POST['quantity'] ) : 1;

    if ( $product_id > 0 ) {
        awesometheme_update_cart_quantity( $product_id, $quantity );

        $cart_total = awesometheme_get_cart_total();
        $promo_discount = awesometheme_get_promo_discount();
        $final_total = awesometheme_get_cart_final_total();
        $applied_promo = awesometheme_get_applied_promo();

        $response = array(
            'count'          => awesometheme_get_cart_count(),
            'total'          => $cart_total,
            'promo_discount' => $promo_discount,
            'final_total'    => $final_total,
            'has_promo'      => ! empty( $applied_promo ),
        );

        // Якщо є застосований промокод, додаємо інформацію про нього
        if ( ! empty( $applied_promo ) ) {
            $response['promo_code'] = $applied_promo['code'];
            $response['discount_text'] = $applied_promo['discount_text'];
            $response['discount_amount'] = number_format( $promo_discount, 2 );
            $response['new_total'] = number_format( $final_total, 2 );
        }

        wp_send_json_success( $response );
    } else {
        wp_send_json_error( 'Невірний ID товару' );
    }
}
add_action( 'wp_ajax_update_cart', 'awesometheme_ajax_update_cart' );
add_action( 'wp_ajax_nopriv_update_cart', 'awesometheme_ajax_update_cart' );

/**
 * AJAX обробник для очищення кошика
 */
function awesometheme_ajax_clear_cart() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    awesometheme_clear_cart();
    wp_send_json_success( array(
        'count' => 0,
        'total' => 0,
        'message' => 'Кошик очищено!'
    ));
}
add_action( 'wp_ajax_clear_cart', 'awesometheme_ajax_clear_cart' );
add_action( 'wp_ajax_nopriv_clear_cart', 'awesometheme_ajax_clear_cart' );

// =====================================================
// Promo Code Functions - Промокоди
// =====================================================
// CPT 'promo_code' зареєстровано в inc/cpt-promo-codes.php
// Група полів ACF: promo_code_details

/**
 * Хелпер функція для отримання даних промокоду
 * Підтримує як ACF поля, так і власні мета-поля
 */
function awesometheme_get_promo_data( $promo_id ) {
    $data = array(
        'discount_type'   => 'percent',
        'discount_value'  => 0,
        'min_order'       => 0,
        'max_uses'        => 0,
        'current_uses'    => 0,
        'expiry_date'     => '',
        'is_active'       => false,
    );

    // Спробуємо отримати дані з ACF Group Field "promo_code_details"
    if ( function_exists( 'get_field' ) ) {
        $acf_data = get_field( 'promo_code_details', $promo_id );

        if ( $acf_data ) {
            // discount_type: якщо number - 1=percent, 2=fixed; якщо text - "percent"/"fixed"
            if ( isset( $acf_data['discount_type'] ) ) {
                $dt = $acf_data['discount_type'];
                if ( is_numeric( $dt ) ) {
                    $data['discount_type'] = ( $dt == 2 ) ? 'fixed' : 'percent';
                } else {
                    $data['discount_type'] = ( $dt === 'fixed' || $dt === '2' ) ? 'fixed' : 'percent';
                }
            }

            // discount_amount
            if ( isset( $acf_data['discount_amount'] ) ) {
                $data['discount_value'] = floatval( $acf_data['discount_amount'] );
            }

            // minimum_order_amount
            if ( isset( $acf_data['minimum_order_amount'] ) ) {
                $data['min_order'] = floatval( $acf_data['minimum_order_amount'] );
            }

            // maximum_usage
            if ( isset( $acf_data['maximum_usage'] ) ) {
                $data['max_uses'] = intval( $acf_data['maximum_usage'] );
            }

            // end_date (date picker format)
            if ( isset( $acf_data['end_date'] ) && ! empty( $acf_data['end_date'] ) ) {
                $data['expiry_date'] = $acf_data['end_date'];
            }

            // activity: True/False field (ACF returns true/false or 1/0)
            if ( isset( $acf_data['activity'] ) ) {
                $data['is_active'] = (bool) $acf_data['activity'];
            }

            // Лічильник використань (зберігаємо в мета)
            $data['current_uses'] = intval( get_post_meta( $promo_id, '_promo_current_uses', true ) );

            return $data;
        }
    }

    // Fallback: власні мета-поля
    $type = get_post_meta( $promo_id, '_promo_discount_type', true );
    $data['discount_type'] = ( $type === 'fixed' ) ? 'fixed' : 'percent';
    $data['discount_value'] = floatval( get_post_meta( $promo_id, '_promo_discount_value', true ) );
    $data['min_order'] = floatval( get_post_meta( $promo_id, '_promo_min_order', true ) );
    $data['max_uses'] = intval( get_post_meta( $promo_id, '_promo_max_uses', true ) );
    $data['current_uses'] = intval( get_post_meta( $promo_id, '_promo_current_uses', true ) );
    $data['expiry_date'] = get_post_meta( $promo_id, '_promo_expiry_date', true );
    $is_active = get_post_meta( $promo_id, '_promo_is_active', true );
    $data['is_active'] = ( $is_active === '1' );

    return $data;
}

/**
 * Валідація та застосування промокоду
 */
function awesometheme_validate_promo_code( $code ) {
    $code = strtoupper( trim( $code ) );

    // Шукаємо промокод в post type 'promo_code'
    $promo_posts = get_posts( array(
        'post_type'      => 'promo_code',
        'posts_per_page' => 1,
        'title'          => $code,
        'post_status'    => 'publish',
    ));

    // Альтернативний пошук по title
    if ( empty( $promo_posts ) ) {
        global $wpdb;
        $promo_id = $wpdb->get_var( $wpdb->prepare(
            "SELECT ID FROM $wpdb->posts WHERE post_title = %s AND post_type = 'promo_code' AND post_status = 'publish'",
            $code
        ));

        if ( $promo_id ) {
            $promo_posts = array( get_post( $promo_id ) );
        }
    }

    if ( empty( $promo_posts ) ) {
        return array( 'valid' => false, 'message' => 'Промокод не знайдено' );
    }

    $promo = $promo_posts[0];
    $promo_id = $promo->ID;

    // Отримуємо дані промокоду через хелпер
    $promo_data = awesometheme_get_promo_data( $promo_id );

    // Перевірка активності
    if ( ! $promo_data['is_active'] ) {
        return array( 'valid' => false, 'message' => 'Промокод неактивний' );
    }

    // Перевірка дати
    if ( ! empty( $promo_data['expiry_date'] ) ) {
        $expiry_timestamp = strtotime( $promo_data['expiry_date'] );
        if ( $expiry_timestamp && $expiry_timestamp < strtotime( 'today' ) ) {
            return array( 'valid' => false, 'message' => 'Термін дії промокоду закінчився' );
        }
    }

    // Перевірка кількості використань
    if ( $promo_data['max_uses'] > 0 && $promo_data['current_uses'] >= $promo_data['max_uses'] ) {
        return array( 'valid' => false, 'message' => 'Ліміт використань промокоду вичерпано' );
    }

    // Перевірка мінімальної суми
    $cart_total = awesometheme_get_cart_total();
    if ( $promo_data['min_order'] > 0 && $cart_total < $promo_data['min_order'] ) {
        return array(
            'valid' => false,
            'message' => 'Мінімальна сума замовлення для цього промокоду: ' . number_format( $promo_data['min_order'], 2 ) . ' ₴'
        );
    }

    // Промокод валідний - розраховуємо знижку
    $discount_type = $promo_data['discount_type'];
    $discount_value = $promo_data['discount_value'];

    if ( $discount_type === 'percent' ) {
        $discount_amount = $cart_total * ( $discount_value / 100 );
        $discount_text = $discount_value . '%';
    } else {
        $discount_amount = floatval( $discount_value );
        $discount_text = number_format( $discount_value, 2 ) . ' ₴';
    }

    // Знижка не може бути більшою за суму кошика
    if ( $discount_amount > $cart_total ) {
        $discount_amount = $cart_total;
    }

    $new_total = $cart_total - $discount_amount;

    return array(
        'valid'           => true,
        'promo_id'        => $promo_id,
        'code'            => $code,
        'discount_type'   => $discount_type,
        'discount_value'  => $discount_value,
        'discount_text'   => $discount_text,
        'discount_amount' => $discount_amount,
        'cart_total'      => $cart_total,
        'new_total'       => $new_total,
        'message'         => 'Промокод застосовано! Знижка: ' . $discount_text,
    );
}

/**
 * Застосувати промокод до сесії
 */
function awesometheme_apply_promo_code( $code ) {
    $validation = awesometheme_validate_promo_code( $code );

    if ( $validation['valid'] ) {
        $_SESSION['applied_promo'] = array(
            'code'            => $validation['code'],
            'promo_id'        => $validation['promo_id'],
            'discount_type'   => $validation['discount_type'],
            'discount_value'  => $validation['discount_value'],
            'discount_text'   => $validation['discount_text'],
        );
    }

    return $validation;
}

/**
 * Видалити застосований промокод
 */
function awesometheme_remove_promo_code() {
    if ( isset( $_SESSION['applied_promo'] ) ) {
        unset( $_SESSION['applied_promo'] );
    }
}

/**
 * Отримати застосований промокод
 */
function awesometheme_get_applied_promo() {
    return isset( $_SESSION['applied_promo'] ) ? $_SESSION['applied_promo'] : null;
}

/**
 * Отримати суму знижки
 */
function awesometheme_get_promo_discount() {
    $promo = awesometheme_get_applied_promo();
    if ( ! $promo ) {
        return 0;
    }

    $cart_total = awesometheme_get_cart_total();

    if ( $promo['discount_type'] === 'percent' ) {
        $discount = $cart_total * ( $promo['discount_value'] / 100 );
    } else {
        $discount = floatval( $promo['discount_value'] );
    }

    // Знижка не може бути більшою за суму кошика
    if ( $discount > $cart_total ) {
        $discount = $cart_total;
    }

    return $discount;
}

/**
 * Отримати фінальну суму з урахуванням промокоду
 */
function awesometheme_get_cart_final_total() {
    $cart_total = awesometheme_get_cart_total();
    $discount = awesometheme_get_promo_discount();
    return max( 0, $cart_total - $discount );
}

/**
 * Збільшити лічильник використань промокоду
 */
function awesometheme_increment_promo_usage( $promo_id ) {
    $current_uses = get_post_meta( $promo_id, '_promo_current_uses', true ) ?: 0;
    update_post_meta( $promo_id, '_promo_current_uses', $current_uses + 1 );
}

/**
 * AJAX обробник для застосування промокоду
 */
function awesometheme_ajax_apply_promo() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $code = isset( $_POST['promo_code'] ) ? sanitize_text_field( $_POST['promo_code'] ) : '';

    if ( empty( $code ) ) {
        wp_send_json_error( array( 'message' => 'Введіть промокод' ) );
    }

    $result = awesometheme_apply_promo_code( $code );

    if ( $result['valid'] ) {
        wp_send_json_success( array(
            'message'         => $result['message'],
            'discount_text'   => $result['discount_text'],
            'discount_amount' => number_format( $result['discount_amount'], 2 ),
            'new_total'       => number_format( $result['new_total'], 2 ),
            'code'            => $result['code'],
        ));
    } else {
        wp_send_json_error( array( 'message' => $result['message'] ) );
    }
}
add_action( 'wp_ajax_apply_promo', 'awesometheme_ajax_apply_promo' );
add_action( 'wp_ajax_nopriv_apply_promo', 'awesometheme_ajax_apply_promo' );

/**
 * AJAX обробник для видалення промокоду
 */
function awesometheme_ajax_remove_promo() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    awesometheme_remove_promo_code();

    $cart_total = awesometheme_get_cart_total();

    wp_send_json_success( array(
        'message' => 'Промокод видалено',
        'total'   => number_format( $cart_total, 2 ),
    ));
}
add_action( 'wp_ajax_remove_promo', 'awesometheme_ajax_remove_promo' );
add_action( 'wp_ajax_nopriv_remove_promo', 'awesometheme_ajax_remove_promo' );

// =====================================================
// Wishlist Functions - Список бажань
// =====================================================

/**
 * Отримати список бажань
 */
function awesometheme_get_wishlist() {
    if ( is_user_logged_in() ) {
        $wishlist = get_user_meta( get_current_user_id(), 'wishlist', true );
        return is_array( $wishlist ) ? $wishlist : array();
    } else {
        return isset( $_SESSION['wishlist'] ) ? $_SESSION['wishlist'] : array();
    }
}

/**
 * Отримати кількість товарів у списку бажань
 */
function awesometheme_get_wishlist_count() {
    return count( awesometheme_get_wishlist() );
}

/**
 * Перевірити чи товар в списку бажань
 */
function awesometheme_is_in_wishlist( $product_id ) {
    $wishlist = awesometheme_get_wishlist();
    return in_array( $product_id, $wishlist );
}

/**
 * Додати/видалити товар зі списку бажань
 */
function awesometheme_toggle_wishlist( $product_id ) {
    $wishlist = awesometheme_get_wishlist();

    if ( in_array( $product_id, $wishlist ) ) {
        // Видаляємо
        $wishlist = array_diff( $wishlist, array( $product_id ) );
        $added = false;
    } else {
        // Додаємо
        $wishlist[] = $product_id;
        $added = true;
    }

    // Зберігаємо
    if ( is_user_logged_in() ) {
        update_user_meta( get_current_user_id(), 'wishlist', array_values( $wishlist ) );
    } else {
        $_SESSION['wishlist'] = array_values( $wishlist );
    }

    return $added;
}

/**
 * AJAX обробник для перемикання в списку бажань
 */
function awesometheme_ajax_toggle_wishlist() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $product_id = isset( $_POST['product_id'] ) ? intval( $_POST['product_id'] ) : 0;

    if ( $product_id > 0 ) {
        $added = awesometheme_toggle_wishlist( $product_id );
        $count = awesometheme_get_wishlist_count();

        wp_send_json_success( array(
            'added'   => $added,
            'count'   => $count,
            'message' => $added ? 'Додано до списку бажань!' : 'Видалено зі списку бажань',
        ));
    } else {
        wp_send_json_error( 'Невірний ID товару' );
    }
}
add_action( 'wp_ajax_toggle_wishlist', 'awesometheme_ajax_toggle_wishlist' );
add_action( 'wp_ajax_nopriv_toggle_wishlist', 'awesometheme_ajax_toggle_wishlist' );

/**
 * При авторизації - переносимо wishlist з сесії в user meta
 */
function awesometheme_merge_wishlist_on_login( $user_login, $user ) {
    if ( isset( $_SESSION['wishlist'] ) && ! empty( $_SESSION['wishlist'] ) ) {
        $session_wishlist = $_SESSION['wishlist'];
        $user_wishlist = get_user_meta( $user->ID, 'wishlist', true );
        $user_wishlist = is_array( $user_wishlist ) ? $user_wishlist : array();

        // Об'єднуємо списки
        $merged_wishlist = array_unique( array_merge( $user_wishlist, $session_wishlist ) );
        update_user_meta( $user->ID, 'wishlist', $merged_wishlist );

        // Очищаємо сесію
        unset( $_SESSION['wishlist'] );
    }
}
add_action( 'wp_login', 'awesometheme_merge_wishlist_on_login', 10, 2 );

// =====================================================
// Order Processing - Обробка замовлень
// =====================================================

/**
 * Завершити замовлення - очистити кошик та зберегти використання промокоду
 */
function awesometheme_complete_order() {
    // Переконуємось що сесія запущена
    if ( session_status() === PHP_SESSION_NONE && ! headers_sent() ) {
        session_start();
    }

    // Якщо був застосований промокод - збільшуємо лічильник
    $promo = awesometheme_get_applied_promo();
    if ( $promo && isset( $promo['promo_id'] ) ) {
        awesometheme_increment_promo_usage( $promo['promo_id'] );
    }

    // Очищаємо промокод з сесії
    awesometheme_remove_promo_code();

    // Очищаємо кошик
    awesometheme_clear_cart();
}

// =====================================================
// LEGACY: Старий обробник замовлень (закоментовано - використовується create_order з wayforpay.php)
// =====================================================

/*
 * AJAX обробник для оформлення замовлення (DEPRECATED - використовуйте create_order)
 */
/*
function awesometheme_ajax_process_order() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    // Перевірка обов'язкових полів
    $required = array( 'first_name', 'last_name', 'email', 'phone' );
    foreach ( $required as $field ) {
        if ( empty( $_POST[ $field ] ) ) {
            wp_send_json_error( array( 'message' => 'Заповніть всі обов\'язкові поля' ) );
        }
    }

    // Отримуємо дані кошика
    $cart = awesometheme_get_cart();
    if ( empty( $cart ) ) {
        wp_send_json_error( array( 'message' => 'Кошик порожній' ) );
    }

    // Дані замовлення
    $order_data = array(
        'customer' => array(
            'first_name' => sanitize_text_field( $_POST['first_name'] ),
            'last_name'  => sanitize_text_field( $_POST['last_name'] ),
            'email'      => sanitize_email( $_POST['email'] ),
            'phone'      => sanitize_text_field( $_POST['phone'] ),
        ),
        'delivery' => array(
            'method'    => sanitize_text_field( $_POST['delivery'] ?? 'nova_poshta' ),
            'city'      => sanitize_text_field( $_POST['city'] ?? '' ),
            'warehouse' => sanitize_text_field( $_POST['warehouse'] ?? '' ),
        ),
        'payment'  => sanitize_text_field( $_POST['payment'] ?? 'cod' ),
        'comment'  => sanitize_textarea_field( $_POST['comment'] ?? '' ),
        'items'    => $cart,
        'subtotal' => awesometheme_get_cart_total(),
        'discount' => awesometheme_get_promo_discount(),
        'total'    => awesometheme_get_cart_final_total(),
        'promo'    => awesometheme_get_applied_promo(),
    );

    // Тут можна зберегти замовлення в базу даних або відправити email
    // Наприклад: awesometheme_save_order( $order_data );

    // Відправка email повідомлення
    $to = get_option( 'admin_email' );
    $subject = 'Нове замовлення на сайті ' . get_bloginfo( 'name' );
    $message = awesometheme_generate_order_email( $order_data );
    $headers = array( 'Content-Type: text/html; charset=UTF-8' );

    wp_mail( $to, $subject, $message, $headers );

    // Завершуємо замовлення
    awesometheme_complete_order();

    wp_send_json_success( array(
        'message' => 'Замовлення успішно оформлено!',
        'redirect' => home_url( '/order-success/' ),
    ));
}
add_action( 'wp_ajax_process_order', 'awesometheme_ajax_process_order' );
add_action( 'wp_ajax_nopriv_process_order', 'awesometheme_ajax_process_order' );
*/

/**
 * Генерує HTML для email повідомлення про замовлення (LEGACY)
 */
function awesometheme_generate_order_email( $order_data ) {
    $html = '<html><body>';
    $html .= '<h2>Нове замовлення</h2>';

    // Контактні дані
    $html .= '<h3>Контактні дані</h3>';
    $html .= '<p><strong>Ім\'я:</strong> ' . esc_html( $order_data['customer']['first_name'] . ' ' . $order_data['customer']['last_name'] ) . '</p>';
    $html .= '<p><strong>Email:</strong> ' . esc_html( $order_data['customer']['email'] ) . '</p>';
    $html .= '<p><strong>Телефон:</strong> ' . esc_html( $order_data['customer']['phone'] ) . '</p>';

    // Доставка
    $html .= '<h3>Доставка</h3>';
    $html .= '<p><strong>Спосіб:</strong> ' . esc_html( $order_data['delivery']['method'] ) . '</p>';
    if ( ! empty( $order_data['delivery']['city'] ) ) {
        $html .= '<p><strong>Місто:</strong> ' . esc_html( $order_data['delivery']['city'] ) . '</p>';
        $html .= '<p><strong>Відділення:</strong> ' . esc_html( $order_data['delivery']['warehouse'] ) . '</p>';
    }

    // Товари
    $html .= '<h3>Товари</h3>';
    $html .= '<table border="1" cellpadding="5">';
    foreach ( $order_data['items'] as $product_id => $quantity ) {
        $product = get_post( $product_id );
        $price = get_field( 'price', $product_id );
        $subtotal = $price ? floatval( $price ) * $quantity : 0;

        $html .= '<tr>';
        $html .= '<td>' . esc_html( $product->post_title ) . '</td>';
        $html .= '<td>x' . esc_html( $quantity ) . '</td>';
        $html .= '<td>' . number_format( $subtotal, 2 ) . ' ₴</td>';
        $html .= '</tr>';
    }
    $html .= '</table>';

    // Підсумок
    $html .= '<h3>Підсумок</h3>';
    $html .= '<p><strong>Товари:</strong> ' . number_format( $order_data['subtotal'], 2 ) . ' ₴</p>';
    if ( $order_data['discount'] > 0 && $order_data['promo'] ) {
        $html .= '<p><strong>Знижка (' . esc_html( $order_data['promo']['code'] ) . '):</strong> -' . number_format( $order_data['discount'], 2 ) . ' ₴</p>';
    }
    $html .= '<p><strong>Разом:</strong> ' . number_format( $order_data['total'], 2 ) . ' ₴</p>';

    // Коментар
    if ( ! empty( $order_data['comment'] ) ) {
        $html .= '<h3>Коментар</h3>';
        $html .= '<p>' . esc_html( $order_data['comment'] ) . '</p>';
    }

    $html .= '</body></html>';

    return $html;
}

// =====================================================
// AJAX оновлення профілю користувача
// =====================================================
function awesometheme_ajax_update_profile() {
    // Перевірка nonce
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    if ( ! is_user_logged_in() ) {
        wp_send_json_error( 'Ви не авторизовані' );
    }

    $current_user = wp_get_current_user();

    $first_name = sanitize_text_field( $_POST['first_name'] ?? '' );
    $last_name = sanitize_text_field( $_POST['last_name'] ?? '' );
    $email = sanitize_email( $_POST['email'] ?? '' );

    // Валідація імені
    if ( empty( $first_name ) || mb_strlen( $first_name ) < 2 ) {
        wp_send_json_error( 'Ім\'я повинно містити мінімум 2 символи' );
    }

    if ( mb_strlen( $first_name ) > 20 ) {
        wp_send_json_error( 'Ім\'я не може бути довше 20 символів' );
    }

    if ( preg_match( '/[0-9]/', $first_name ) || ! preg_match( '/^[\p{L}\s\-\']+$/u', $first_name ) ) {
        wp_send_json_error( 'Ім\'я може містити лише літери' );
    }

    // Валідація прізвища
    if ( empty( $last_name ) || mb_strlen( $last_name ) < 2 ) {
        wp_send_json_error( 'Прізвище повинно містити мінімум 2 символи' );
    }

    if ( mb_strlen( $last_name ) > 20 ) {
        wp_send_json_error( 'Прізвище не може бути довше 20 символів' );
    }

    if ( preg_match( '/[0-9]/', $last_name ) || ! preg_match( '/^[\p{L}\s\-\']+$/u', $last_name ) ) {
        wp_send_json_error( 'Прізвище може містити лише літери' );
    }

    // Валідація email
    if ( empty( $email ) || ! is_email( $email ) ) {
        wp_send_json_error( 'Введіть коректний email' );
    }

    // Перевірка що email закінчується на @gmail.com
    if ( ! preg_match( '/@gmail\.com$/i', $email ) ) {
        wp_send_json_error( 'Email повинен закінчуватися на @gmail.com' );
    }

    if ( $email !== $current_user->user_email && email_exists( $email ) ) {
        wp_send_json_error( 'Користувач з таким email вже існує' );
    }

    // Оновлюємо профіль
    $display_name = $first_name . ' ' . $last_name;
    $email_changed = ( $email !== $current_user->user_email );
    $user_id = $current_user->ID;

    $result = wp_update_user( array(
        'ID'           => $user_id,
        'first_name'   => $first_name,
        'last_name'    => $last_name,
        'display_name' => $display_name,
        'user_email'   => $email,
    ));

    if ( is_wp_error( $result ) ) {
        wp_send_json_error( 'Помилка оновлення профілю' );
    }

    // Якщо email змінився - оновлюємо user_login і переавторизовуємо
    if ( $email_changed ) {
        global $wpdb;
        // Оновлюємо user_login напряму в базі даних (WordPress не дозволяє це через wp_update_user)
        $wpdb->update(
            $wpdb->users,
            array( 'user_login' => $email ),
            array( 'ID' => $user_id )
        );
        // Очищуємо кеш користувача
        clean_user_cache( $user_id );

        // Переавторизовуємо користувача з новим логіном
        wp_clear_auth_cookie();
        wp_set_current_user( $user_id );
        wp_set_auth_cookie( $user_id, true );
    }

    wp_send_json_success( array(
        'message'      => 'Профіль успішно оновлено!',
        'display_name' => $display_name,
        'email'        => $email,
        'first_name'   => $first_name,
        'last_name'    => $last_name,
    ));
}
add_action( 'wp_ajax_update_profile', 'awesometheme_ajax_update_profile' );

// =====================================================
// AJAX видалення користувача адміністратором
// =====================================================
function awesometheme_ajax_admin_delete_user() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    // Перевіряємо чи користувач є адміністратором
    if ( ! current_user_can( 'administrator' ) ) {
        wp_send_json_error( 'Недостатньо прав для виконання цієї дії' );
    }

    $user_id = isset( $_POST['user_id'] ) ? intval( $_POST['user_id'] ) : 0;

    if ( ! $user_id ) {
        wp_send_json_error( 'Невірний ID користувача' );
    }

    // Не можна видалити себе
    if ( $user_id === get_current_user_id() ) {
        wp_send_json_error( 'Ви не можете видалити свій акаунт таким чином' );
    }

    // Перевіряємо чи користувач існує
    $user = get_user_by( 'ID', $user_id );
    if ( ! $user ) {
        wp_send_json_error( 'Користувача не знайдено' );
    }

    // Не можна видалити іншого адміністратора
    if ( in_array( 'administrator', $user->roles ) ) {
        wp_send_json_error( 'Не можна видалити адміністратора' );
    }

    // Підключаємо файл для видалення користувачів
    require_once( ABSPATH . 'wp-admin/includes/user.php' );

    // Видаляємо користувача
    $result = wp_delete_user( $user_id );

    if ( $result ) {
        wp_send_json_success( 'Користувача успішно видалено' );
    } else {
        wp_send_json_error( 'Помилка видалення користувача' );
    }
}
add_action( 'wp_ajax_admin_delete_user', 'awesometheme_ajax_admin_delete_user' );

// =====================================================
// Допоміжні функції для завантаження аватарки
// =====================================================

/**
 * Тимчасово дозволяємо завантаження файлів для аватарок
 */
function awesometheme_allow_avatar_upload( $allcaps, $caps, $args ) {
    if ( isset( $caps[0] ) && $caps[0] === 'upload_files' ) {
        $allcaps['upload_files'] = true;
    }
    return $allcaps;
}

/**
 * Додаємо всі формати зображень для аватарок
 */
function awesometheme_avatar_mime_types( $mimes ) {
    $mimes['jfif'] = 'image/jpeg';
    $mimes['jpe'] = 'image/jpeg';
    $mimes['webp'] = 'image/webp';
    $mimes['heic'] = 'image/heic';
    $mimes['heif'] = 'image/heif';
    $mimes['avif'] = 'image/avif';
    $mimes['bmp'] = 'image/bmp';
    $mimes['tiff'] = 'image/tiff';
    $mimes['tif'] = 'image/tiff';
    return $mimes;
}

// =====================================================
// Фільтр для відображення кастомної аватарки скрізь
// =====================================================

/**
 * Замінюємо стандартний аватар WordPress на кастомний
 */
function awesometheme_custom_avatar( $avatar, $id_or_email, $size, $default, $alt, $args = array() ) {
    // Отримуємо ID користувача
    $user_id = 0;

    if ( is_numeric( $id_or_email ) ) {
        $user_id = (int) $id_or_email;
    } elseif ( is_object( $id_or_email ) ) {
        if ( ! empty( $id_or_email->user_id ) ) {
            $user_id = (int) $id_or_email->user_id;
        } elseif ( ! empty( $id_or_email->ID ) ) {
            $user_id = (int) $id_or_email->ID;
        }
    } elseif ( is_string( $id_or_email ) && is_email( $id_or_email ) ) {
        $user = get_user_by( 'email', $id_or_email );
        if ( $user ) {
            $user_id = $user->ID;
        }
    }

    if ( ! $user_id ) {
        return $avatar;
    }

    // Перевіряємо чи є кастомна аватарка
    $custom_avatar = get_user_meta( $user_id, 'custom_avatar', true );

    if ( ! $custom_avatar ) {
        return $avatar;
    }

    // Формуємо класи
    $class = array( 'avatar', 'avatar-' . (int) $size, 'photo' );
    if ( ! empty( $args['class'] ) ) {
        if ( is_array( $args['class'] ) ) {
            $class = array_merge( $class, $args['class'] );
        } else {
            $class[] = $args['class'];
        }
    }

    // Повертаємо кастомний аватар
    return sprintf(
        '<img alt="%s" src="%s" class="%s" height="%d" width="%d" loading="lazy" decoding="async" />',
        esc_attr( $alt ),
        esc_url( $custom_avatar ),
        esc_attr( implode( ' ', $class ) ),
        (int) $size,
        (int) $size
    );
}
add_filter( 'get_avatar', 'awesometheme_custom_avatar', 10, 6 );

/**
 * Замінюємо URL аватара на кастомний
 */
function awesometheme_custom_avatar_url( $url, $id_or_email, $args ) {
    // Отримуємо ID користувача
    $user_id = 0;

    if ( is_numeric( $id_or_email ) ) {
        $user_id = (int) $id_or_email;
    } elseif ( is_object( $id_or_email ) ) {
        if ( ! empty( $id_or_email->user_id ) ) {
            $user_id = (int) $id_or_email->user_id;
        } elseif ( ! empty( $id_or_email->ID ) ) {
            $user_id = (int) $id_or_email->ID;
        }
    } elseif ( is_string( $id_or_email ) && is_email( $id_or_email ) ) {
        $user = get_user_by( 'email', $id_or_email );
        if ( $user ) {
            $user_id = $user->ID;
        }
    }

    if ( ! $user_id ) {
        return $url;
    }

    // Перевіряємо чи є кастомна аватарка
    $custom_avatar = get_user_meta( $user_id, 'custom_avatar', true );

    if ( $custom_avatar ) {
        return $custom_avatar;
    }

    return $url;
}
add_filter( 'get_avatar_url', 'awesometheme_custom_avatar_url', 10, 3 );

// =====================================================
// AJAX завантаження аватара користувача
// =====================================================
function awesometheme_ajax_upload_avatar() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    if ( ! is_user_logged_in() ) {
        wp_send_json_error( 'Ви не авторизовані' );
    }

    if ( empty( $_FILES['avatar'] ) ) {
        wp_send_json_error( 'Файл не завантажено' );
    }

    $file = $_FILES['avatar'];

    // Перевірка помилок завантаження
    if ( $file['error'] !== UPLOAD_ERR_OK ) {
        wp_send_json_error( 'Помилка завантаження файлу' );
    }

    // Перевірка розміру (2MB)
    if ( $file['size'] > 2 * 1024 * 1024 ) {
        wp_send_json_error( 'Файл занадто великий. Максимум 2MB.' );
    }

    // Перевірка типу файлу
    $allowed_types = array(
        'image/jpeg',
        'image/png',
        'image/gif',
        'image/webp',
        'image/bmp',
        'image/tiff',
        'image/svg+xml',
        'image/x-icon',
        'image/vnd.microsoft.icon',
        'image/heic',
        'image/heif',
        'image/avif',
    );
    $finfo = finfo_open( FILEINFO_MIME_TYPE );
    $mime_type = finfo_file( $finfo, $file['tmp_name'] );
    finfo_close( $finfo );

    // JFIF файли часто визначаються як image/jpeg
    if ( ! in_array( $mime_type, $allowed_types ) ) {
        wp_send_json_error( 'Непідтримуваний формат зображення. Дозволені формати: JPG, JPEG, PNG, GIF, WebP, BMP, TIFF, SVG, ICO, HEIC, AVIF.' );
    }

    // Підключаємо функції для роботи з медіа
    require_once( ABSPATH . 'wp-admin/includes/image.php' );
    require_once( ABSPATH . 'wp-admin/includes/file.php' );
    require_once( ABSPATH . 'wp-admin/includes/media.php' );

    $user_id = get_current_user_id();

    // Видаляємо старий аватар якщо є
    $old_avatar_id = get_user_meta( $user_id, 'custom_avatar_id', true );
    if ( $old_avatar_id ) {
        wp_delete_attachment( $old_avatar_id, true );
    }

    // Тимчасово дозволяємо завантаження файлів для всіх користувачів
    add_filter( 'user_has_cap', 'awesometheme_allow_avatar_upload', 10, 3 );

    // Дозволяємо додаткові MIME типи для аватарок
    add_filter( 'upload_mimes', 'awesometheme_avatar_mime_types', 99 );

    // Завантажуємо файл
    $upload = wp_handle_upload( $file, array( 'test_form' => false ) );

    // Знімаємо фільтри
    remove_filter( 'user_has_cap', 'awesometheme_allow_avatar_upload', 10 );
    remove_filter( 'upload_mimes', 'awesometheme_avatar_mime_types', 99 );

    if ( isset( $upload['error'] ) ) {
        wp_send_json_error( 'Помилка завантаження: ' . $upload['error'] );
    }

    // Створюємо attachment
    $attachment = array(
        'post_mime_type' => $upload['type'],
        'post_title'     => 'avatar-user-' . $user_id,
        'post_content'   => '',
        'post_status'    => 'inherit',
    );

    $attachment_id = wp_insert_attachment( $attachment, $upload['file'] );

    if ( is_wp_error( $attachment_id ) ) {
        wp_send_json_error( 'Помилка збереження файлу' );
    }

    // Генеруємо метадані для зображення
    $attachment_data = wp_generate_attachment_metadata( $attachment_id, $upload['file'] );
    wp_update_attachment_metadata( $attachment_id, $attachment_data );

    // Зберігаємо в мета користувача
    update_user_meta( $user_id, 'custom_avatar', $upload['url'] );
    update_user_meta( $user_id, 'custom_avatar_id', $attachment_id );

    wp_send_json_success( array(
        'message' => 'Фото профілю оновлено!',
        'url'     => $upload['url'],
    ));
}
add_action( 'wp_ajax_upload_avatar', 'awesometheme_ajax_upload_avatar' );

// =====================================================
// AJAX видалення аватара користувача
// =====================================================
function awesometheme_ajax_remove_avatar() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    if ( ! is_user_logged_in() ) {
        wp_send_json_error( 'Ви не авторизовані' );
    }

    $user_id = get_current_user_id();

    // Видаляємо attachment якщо є
    $avatar_id = get_user_meta( $user_id, 'custom_avatar_id', true );
    if ( $avatar_id ) {
        wp_delete_attachment( $avatar_id, true );
    }

    // Видаляємо мета дані
    delete_user_meta( $user_id, 'custom_avatar' );
    delete_user_meta( $user_id, 'custom_avatar_id' );

    // Отримуємо URL дефолтного граватара
    $default_avatar = get_avatar_url( $user_id, array( 'size' => 120 ) );

    wp_send_json_success( array(
        'message'        => 'Фото профілю видалено',
        'default_avatar' => $default_avatar,
    ));
}
add_action( 'wp_ajax_remove_avatar', 'awesometheme_ajax_remove_avatar' );

