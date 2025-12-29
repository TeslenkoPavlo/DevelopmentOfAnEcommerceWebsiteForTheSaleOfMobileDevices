<?php
/**
 * Функції для роботи з користувачами
 * Production-ready авторизація та реєстрація
 */

/**
 * Включаємо реєстрацію користувачів на сайті
 */
function awesometheme_enable_user_registration() {
    // Дозволяємо реєстрацію користувачів
    if ( get_option( 'users_can_register' ) != 1 ) {
        update_option( 'users_can_register', 1 );
    }

    // Встановлюємо роль за замовчуванням як "subscriber" (або "customer" якщо є)
    $default_role = get_option( 'default_role' );
    if ( $default_role === 'administrator' ) {
        update_option( 'default_role', 'subscriber' );
    }
}
add_action( 'after_setup_theme', 'awesometheme_enable_user_registration' );

/**
 * Реєструємо кастомну роль "customer" для покупців
 */
function awesometheme_register_customer_role() {
    if ( ! get_role( 'customer' ) ) {
        add_role( 'customer', 'Покупець', array(
            'read'         => true,
            'edit_posts'   => false,
            'delete_posts' => false,
        ));
    }
}
add_action( 'init', 'awesometheme_register_customer_role' );

/**
 * Обробка реєстрації нового користувача
 */
function awesometheme_process_registration() {
    if ( ! isset( $_POST['action'] ) || $_POST['action'] !== 'register' ) {
        return array( 'success' => false, 'error' => '' );
    }

    // Перевірка nonce
    if ( ! wp_verify_nonce( $_POST['register_nonce'] ?? '', 'awesometheme_register' ) ) {
        return array( 'success' => false, 'error' => 'Помилка безпеки. Оновіть сторінку і спробуйте ще раз.' );
    }

    // Honeypot перевірка (захист від ботів)
    if ( ! empty( $_POST['website_url'] ?? '' ) ) {
        // Це бот - тихо відхиляємо
        return array( 'success' => false, 'error' => 'Помилка реєстрації. Спробуйте пізніше.' );
    }

    // Rate limiting - перевіряємо чи не занадто часто з цього IP
    $ip = awesometheme_get_client_ip();
    $transient_key = 'register_attempts_' . md5( $ip );
    $attempts = get_transient( $transient_key );

    if ( $attempts && $attempts >= 5 ) {
        return array( 'success' => false, 'error' => 'Забагато спроб реєстрації. Спробуйте через 15 хвилин.' );
    }

    // Збільшуємо лічильник спроб
    set_transient( $transient_key, ( $attempts ? $attempts + 1 : 1 ), 15 * MINUTE_IN_SECONDS );

    // Отримуємо дані
    $email = sanitize_email( $_POST['register_email'] ?? '' );
    $password = $_POST['register_password'] ?? '';
    $password_confirm = $_POST['register_password_confirm'] ?? '';
    $first_name = sanitize_text_field( $_POST['register_first_name'] ?? '' );
    $last_name = sanitize_text_field( $_POST['register_last_name'] ?? '' );

    // =====================================================
    // Валідація Email
    // =====================================================
    if ( empty( $email ) ) {
        return array( 'success' => false, 'error' => 'Email є обов\'язковим полем.' );
    }

    if ( ! is_email( $email ) ) {
        return array( 'success' => false, 'error' => 'Введіть коректний email.' );
    }

    // Перевірка що email закінчується на @gmail.com
    if ( ! preg_match( '/@gmail\.com$/i', $email ) ) {
        return array( 'success' => false, 'error' => 'Email повинен закінчуватися на @gmail.com' );
    }

    // Перевірка чи email вже зареєстрований (ДО створення користувача)
    if ( email_exists( $email ) ) {
        return array( 'success' => false, 'error' => 'Користувач з таким email вже зареєстрований. Спробуйте увійти або використайте інший email.' );
    }

    if ( username_exists( $email ) ) {
        return array( 'success' => false, 'error' => 'Користувач з таким email вже зареєстрований. Спробуйте увійти або використайте інший email.' );
    }

    // =====================================================
    // Валідація Імені
    // =====================================================
    if ( empty( $first_name ) ) {
        return array( 'success' => false, 'error' => 'Ім\'я є обов\'язковим полем.' );
    }

    if ( mb_strlen( $first_name ) > 20 ) {
        return array( 'success' => false, 'error' => 'Ім\'я не може бути довше 20 символів.' );
    }

    if ( mb_strlen( $first_name ) < 2 ) {
        return array( 'success' => false, 'error' => 'Ім\'я повинно містити мінімум 2 символи.' );
    }

    if ( preg_match( '/[0-9]/', $first_name ) ) {
        return array( 'success' => false, 'error' => 'Ім\'я не може містити цифри.' );
    }

    if ( ! preg_match( '/^[\p{L}\s\-\']+$/u', $first_name ) ) {
        return array( 'success' => false, 'error' => 'Ім\'я може містити лише літери, пробіли, дефіси та апострофи.' );
    }

    // =====================================================
    // Валідація Прізвища (обов'язкове)
    // =====================================================
    if ( empty( $last_name ) ) {
        return array( 'success' => false, 'error' => 'Прізвище є обов\'язковим полем.' );
    }

    if ( mb_strlen( $last_name ) > 20 ) {
        return array( 'success' => false, 'error' => 'Прізвище не може бути довше 20 символів.' );
    }

    if ( mb_strlen( $last_name ) < 2 ) {
        return array( 'success' => false, 'error' => 'Прізвище повинно містити мінімум 2 символи.' );
    }

    if ( preg_match( '/[0-9]/', $last_name ) ) {
        return array( 'success' => false, 'error' => 'Прізвище не може містити цифри.' );
    }

    if ( ! preg_match( '/^[\p{L}\s\-\']+$/u', $last_name ) ) {
        return array( 'success' => false, 'error' => 'Прізвище може містити лише літери, пробіли, дефіси та апострофи.' );
    }


    // =====================================================
    // Валідація Пароля
    // =====================================================
    if ( strlen( $password ) < 8 ) {
        return array( 'success' => false, 'error' => 'Пароль повинен містити мінімум 8 символів.' );
    }

    if ( ! preg_match( '/[A-Z]/', $password ) || ! preg_match( '/[0-9]/', $password ) ) {
        return array( 'success' => false, 'error' => 'Пароль повинен містити хоча б одну велику літеру та цифру.' );
    }

    if ( $password !== $password_confirm ) {
        return array( 'success' => false, 'error' => 'Паролі не співпадають.' );
    }

    // Перевірка згоди з політикою конфіденційності
    if ( empty( $_POST['agree_terms'] ) ) {
        return array( 'success' => false, 'error' => 'Необхідно погодитись з політикою конфіденційності.' );
    }

    // Створюємо користувача
    $user_id = wp_create_user( $email, $password, $email );

    if ( is_wp_error( $user_id ) ) {
        return array( 'success' => false, 'error' => 'Помилка реєстрації. Спробуйте пізніше.' );
    }

    // Оновлюємо дані користувача
    wp_update_user( array(
        'ID'           => $user_id,
        'first_name'   => $first_name,
        'last_name'    => $last_name,
        'display_name' => $first_name . ' ' . $last_name,
        'role'         => 'customer', // Встановлюємо роль покупця
    ));


    // Зберігаємо дату реєстрації
    update_user_meta( $user_id, 'registration_ip', $ip );
    update_user_meta( $user_id, 'registration_date', current_time( 'mysql' ) );

    // Надсилаємо email з підтвердженням реєстрації
    awesometheme_send_welcome_email( $user_id );

    // Автоматичний вхід після реєстрації
    wp_set_current_user( $user_id );
    wp_set_auth_cookie( $user_id, true );

    // Очищаємо лічильник спроб
    delete_transient( $transient_key );

    return array( 'success' => true, 'user_id' => $user_id );
}

/**
 * Обробка входу користувача
 */
function awesometheme_process_login() {
    if ( ! isset( $_POST['action'] ) || $_POST['action'] !== 'login' ) {
        return array( 'success' => false, 'error' => '' );
    }

    // Перевірка nonce
    if ( ! wp_verify_nonce( $_POST['login_nonce'] ?? '', 'awesometheme_login' ) ) {
        return array( 'success' => false, 'error' => 'Помилка безпеки. Оновіть сторінку і спробуйте ще раз.' );
    }

    // Rate limiting
    $ip = awesometheme_get_client_ip();
    $transient_key = 'login_attempts_' . md5( $ip );
    $attempts = get_transient( $transient_key );

    if ( $attempts && $attempts >= 10 ) {
        return array( 'success' => false, 'error' => 'Забагато спроб входу. Спробуйте через 30 хвилин.' );
    }

    $email = sanitize_email( $_POST['login_email'] ?? '' );
    $password = $_POST['login_password'] ?? '';
    $remember = isset( $_POST['remember'] );

    if ( empty( $email ) || empty( $password ) ) {
        return array( 'success' => false, 'error' => 'Введіть email та пароль.' );
    }

    // Спробуємо увійти
    $creds = array(
        'user_login'    => $email,
        'user_password' => $password,
        'remember'      => $remember,
    );

    $user = wp_signon( $creds, is_ssl() );

    if ( is_wp_error( $user ) ) {
        // Збільшуємо лічильник спроб
        set_transient( $transient_key, ( $attempts ? $attempts + 1 : 1 ), 30 * MINUTE_IN_SECONDS );

        return array( 'success' => false, 'error' => 'Невірний email або пароль.' );
    }

    // Успішний вхід - очищаємо лічильник
    delete_transient( $transient_key );

    // Логуємо успішний вхід
    update_user_meta( $user->ID, 'last_login', current_time( 'mysql' ) );
    update_user_meta( $user->ID, 'last_login_ip', $ip );

    return array( 'success' => true, 'user_id' => $user->ID );
}

/**
 * Отримуємо IP адресу клієнта
 */
function awesometheme_get_client_ip() {
    $ip = '';

    if ( ! empty( $_SERVER['HTTP_CLIENT_IP'] ) ) {
        $ip = $_SERVER['HTTP_CLIENT_IP'];
    } elseif ( ! empty( $_SERVER['HTTP_X_FORWARDED_FOR'] ) ) {
        $ip = explode( ',', $_SERVER['HTTP_X_FORWARDED_FOR'] )[0];
    } elseif ( ! empty( $_SERVER['REMOTE_ADDR'] ) ) {
        $ip = $_SERVER['REMOTE_ADDR'];
    }

    return sanitize_text_field( $ip );
}

/**
 * Надсилаємо вітальний email новому користувачу
 */
function awesometheme_send_welcome_email( $user_id ) {
    $user = get_userdata( $user_id );

    if ( ! $user ) {
        return false;
    }

    $to = $user->user_email;
    $site_name = get_bloginfo( 'name' );
    $subject = sprintf( 'Ласкаво просимо до %s!', $site_name );

    $message = sprintf(
        "Привіт, %s!\n\n" .
        "Дякуємо за реєстрацію на сайті %s.\n\n" .
        "Ваш email для входу: %s\n\n" .
        "Тепер ви можете:\n" .
        "• Переглядати історію замовлень\n" .
        "• Зберігати товари у список бажань\n" .
        "• Швидко оформлювати замовлення\n\n" .
        "Увійти в особистий кабінет: %s\n\n" .
        "З повагою,\n" .
        "Команда %s",
        $user->first_name ?: $user->display_name,
        $site_name,
        $user->user_email,
        home_url( '/my-account/' ),
        $site_name
    );

    $headers = array( 'Content-Type: text/plain; charset=UTF-8' );

    return wp_mail( $to, $subject, $message, $headers );
}

/**
 * Надсилаємо email при відновленні пароля
 */
function awesometheme_custom_password_reset_message( $message, $key, $user_login, $user_data ) {
    $site_name = get_bloginfo( 'name' );
    $reset_url = network_site_url( "wp-login.php?action=rp&key=$key&login=" . rawurlencode( $user_login ), 'login' );

    $message = sprintf( "Привіт!\n\n" );
    $message .= sprintf( "Хтось запросив відновлення пароля для вашого акаунту на сайті %s.\n\n", $site_name );
    $message .= "Якщо це були ви, перейдіть за посиланням нижче для встановлення нового пароля:\n\n";
    $message .= $reset_url . "\n\n";
    $message .= "Якщо ви не запитували відновлення пароля, просто проігноруйте цей лист.\n\n";
    $message .= sprintf( "З повагою,\nКоманда %s", $site_name );

    return $message;
}
add_filter( 'retrieve_password_message', 'awesometheme_custom_password_reset_message', 10, 4 );

/**
 * Змінюємо заголовок email відновлення пароля
 */
function awesometheme_custom_password_reset_title( $title ) {
    return sprintf( 'Відновлення пароля на %s', get_bloginfo( 'name' ) );
}
add_filter( 'retrieve_password_title', 'awesometheme_custom_password_reset_title' );

/**
 * Редирект після входу - покупці на головну, адміни в адмінку
 */
function awesometheme_login_redirect( $redirect_to, $requested_redirect_to, $user ) {
    if ( ! is_wp_error( $user ) && $user ) {
        if ( in_array( 'administrator', (array) $user->roles ) || in_array( 'editor', (array) $user->roles ) ) {
            return admin_url();
        }
        // Перевіряємо чи існує сторінка my-account
        $my_account_page = get_page_by_path( 'my-account' );
        if ( $my_account_page ) {
            return get_permalink( $my_account_page );
        }
        return home_url();
    }
    return $redirect_to;
}
add_filter( 'login_redirect', 'awesometheme_login_redirect', 10, 3 );

/**
 * Редирект з wp-login.php на кастомну сторінку (опціонально)
 */
function awesometheme_redirect_login_page() {
    $login_page = home_url( '/login/' );
    $page_viewed = basename( $_SERVER['REQUEST_URI'] );

    // Не редиректимо якщо це logout, lostpassword, або POST запит
    if ( strpos( $page_viewed, 'wp-login.php' ) !== false ) {
        $action = $_GET['action'] ?? '';

        // Дозволяємо деякі дії через стандартний wp-login.php
        $allowed_actions = array( 'logout', 'lostpassword', 'rp', 'resetpass', 'postpass' );

        if ( ! in_array( $action, $allowed_actions ) && $_SERVER['REQUEST_METHOD'] !== 'POST' && ! is_user_logged_in() ) {
            wp_redirect( $login_page );
            exit;
        }
    }
}
// add_action( 'init', 'awesometheme_redirect_login_page' ); // Розкоментуйте для редиректу

/**
 * Заборона доступу до адмінки для звичайних користувачів
 */
function awesometheme_restrict_admin_access() {
    if ( is_admin() && ! current_user_can( 'edit_posts' ) && ! wp_doing_ajax() ) {
        wp_redirect( home_url( '/my-account/' ) );
        exit;
    }
}
add_action( 'admin_init', 'awesometheme_restrict_admin_access' );

/**
 * Приховуємо адмін-бар для звичайних користувачів
 */
function awesometheme_hide_admin_bar_for_customers() {
    if ( ! current_user_can( 'edit_posts' ) ) {
        show_admin_bar( false );
    }
}
add_action( 'after_setup_theme', 'awesometheme_hide_admin_bar_for_customers' );

/**
 * Функція для перевірки сили пароля (для JS)
 */
function awesometheme_password_strength_check() {
    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    $password = $_POST['password'] ?? '';
    $strength = 0;
    $feedback = array();

    if ( strlen( $password ) >= 8 ) {
        $strength++;
    } else {
        $feedback[] = 'Мінімум 8 символів';
    }

    if ( preg_match( '/[a-z]/', $password ) ) {
        $strength++;
    } else {
        $feedback[] = 'Додайте малу літеру';
    }

    if ( preg_match( '/[A-Z]/', $password ) ) {
        $strength++;
    } else {
        $feedback[] = 'Додайте велику літеру';
    }

    if ( preg_match( '/[0-9]/', $password ) ) {
        $strength++;
    } else {
        $feedback[] = 'Додайте цифру';
    }

    if ( preg_match( '/[^a-zA-Z0-9]/', $password ) ) {
        $strength++;
    }

    wp_send_json_success( array(
        'strength' => $strength,
        'feedback' => $feedback,
    ) );
}
add_action( 'wp_ajax_nopriv_password_strength', 'awesometheme_password_strength_check' );
add_action( 'wp_ajax_password_strength', 'awesometheme_password_strength_check' );

