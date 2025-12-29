<?php
/**
 * Custom Post Type: Promo Codes (Промокоди)
 *
 * Кастомний тип запису для управління промокодами
 */

/**
 * Реєстрація CPT промокодів
 */
function awesometheme_register_promo_codes_cpt() {
    $labels = array(
        'name'               => 'Промокоди',
        'singular_name'      => 'Промокод',
        'menu_name'          => 'Промокоди',
        'name_admin_bar'     => 'Промокод',
        'add_new'            => 'Додати новий',
        'add_new_item'       => 'Додати новий промокод',
        'new_item'           => 'Новий промокод',
        'edit_item'          => 'Редагувати промокод',
        'view_item'          => 'Переглянути промокод',
        'all_items'          => 'Всі промокоди',
        'search_items'       => 'Шукати промокоди',
        'parent_item_colon'  => 'Батьківський промокод:',
        'not_found'          => 'Промокодів не знайдено.',
        'not_found_in_trash' => 'В кошику промокодів не знайдено.',
    );

    $args = array(
        'labels'              => $labels,
        'public'              => false,
        'publicly_queryable'  => false,
        'show_ui'             => true,
        'show_in_menu'        => true,
        'query_var'           => false,
        'rewrite'             => false,
        'capability_type'     => 'post',
        'has_archive'         => false,
        'hierarchical'        => false,
        'menu_position'       => 30,
        'menu_icon'           => 'dashicons-tickets-alt',
        'supports'            => array( 'title' ),
        'exclude_from_search' => true,
        'show_in_rest'        => false,
    );

    register_post_type( 'promo_code', $args );
}
add_action( 'init', 'awesometheme_register_promo_codes_cpt' );

/**
 * Додаємо мета-бокс якщо ACF не підключено
 */
function awesometheme_promo_code_meta_boxes() {
    // Якщо ACF активний і є група полів - не додаємо мета-бокс
    if ( function_exists( 'get_field' ) ) {
        $acf_data = get_field( 'promo_code_details', get_the_ID() );
        // Перевіряємо чи існує група полів ACF для цього типу
        if ( function_exists( 'acf_get_field_groups' ) ) {
            $field_groups = acf_get_field_groups( array( 'post_type' => 'promo_code' ) );
            if ( ! empty( $field_groups ) ) {
                return; // ACF поля підключені
            }
        }
    }

    add_meta_box(
        'promo_code_details',
        'Налаштування промокоду',
        'awesometheme_promo_code_meta_box_callback',
        'promo_code',
        'normal',
        'high'
    );
}
add_action( 'add_meta_boxes', 'awesometheme_promo_code_meta_boxes' );

/**
 * Callback для мета-бокса промокоду (fallback якщо немає ACF)
 */
function awesometheme_promo_code_meta_box_callback( $post ) {
    wp_nonce_field( 'awesometheme_promo_code_nonce', 'promo_code_nonce' );

    $discount_type = get_post_meta( $post->ID, '_promo_discount_type', true ) ?: 'percent';
    $discount_value = get_post_meta( $post->ID, '_promo_discount_value', true ) ?: '';
    $min_order = get_post_meta( $post->ID, '_promo_min_order', true ) ?: '';
    $max_uses = get_post_meta( $post->ID, '_promo_max_uses', true ) ?: '';
    $current_uses = get_post_meta( $post->ID, '_promo_current_uses', true ) ?: 0;
    $expiry_date = get_post_meta( $post->ID, '_promo_expiry_date', true ) ?: '';
    $is_active = get_post_meta( $post->ID, '_promo_is_active', true );
    $is_active = $is_active === '' ? '1' : $is_active;
    ?>
    <style>
        .promo-meta-table th { text-align: left; padding: 10px 10px 10px 0; width: 200px; }
        .promo-meta-table td { padding: 10px 0; }
        .promo-meta-table input[type="number"],
        .promo-meta-table input[type="date"],
        .promo-meta-table select { width: 200px; }
        .promo-meta-table .description { color: #666; font-size: 12px; margin-top: 5px; }
    </style>
    <table class="promo-meta-table">
        <tr>
            <th><label for="promo_discount_type">Тип знижки</label></th>
            <td>
                <select name="promo_discount_type" id="promo_discount_type">
                    <option value="percent" <?php selected( $discount_type, 'percent' ); ?>>Відсоток (%)</option>
                    <option value="fixed" <?php selected( $discount_type, 'fixed' ); ?>>Фіксована сума (₴)</option>
                </select>
            </td>
        </tr>
        <tr>
            <th><label for="promo_discount_value">Розмір знижки</label></th>
            <td>
                <input type="number" name="promo_discount_value" id="promo_discount_value"
                       value="<?php echo esc_attr( $discount_value ); ?>" step="0.01" min="0">
                <p class="description">Наприклад: 10 для 10% або 100 для 100₴</p>
            </td>
        </tr>
        <tr>
            <th><label for="promo_min_order">Мінімальна сума замовлення</label></th>
            <td>
                <input type="number" name="promo_min_order" id="promo_min_order"
                       value="<?php echo esc_attr( $min_order ); ?>" step="0.01" min="0">
                <p class="description">Залиште 0 або порожнім для без обмежень</p>
            </td>
        </tr>
        <tr>
            <th><label for="promo_max_uses">Максимум використань</label></th>
            <td>
                <input type="number" name="promo_max_uses" id="promo_max_uses"
                       value="<?php echo esc_attr( $max_uses ); ?>" min="0">
                <p class="description">Залиште 0 для безлімітного використання</p>
            </td>
        </tr>
        <tr>
            <th>Використано разів</th>
            <td><strong><?php echo intval( $current_uses ); ?></strong></td>
        </tr>
        <tr>
            <th><label for="promo_expiry_date">Дата закінчення</label></th>
            <td>
                <input type="date" name="promo_expiry_date" id="promo_expiry_date"
                       value="<?php echo esc_attr( $expiry_date ); ?>">
                <p class="description">Залиште порожнім для безстрокового промокоду</p>
            </td>
        </tr>
        <tr>
            <th><label for="promo_is_active">Статус</label></th>
            <td>
                <label>
                    <input type="checkbox" name="promo_is_active" id="promo_is_active" value="1"
                           <?php checked( $is_active, '1' ); ?>>
                    Промокод активний
                </label>
            </td>
        </tr>
    </table>
    <?php
}

/**
 * Зберігаємо мета-поля промокоду
 */
function awesometheme_save_promo_code_meta( $post_id ) {
    // Перевірка nonce
    if ( ! isset( $_POST['promo_code_nonce'] ) || ! wp_verify_nonce( $_POST['promo_code_nonce'], 'awesometheme_promo_code_nonce' ) ) {
        return;
    }

    // Перевірка автозбереження
    if ( defined( 'DOING_AUTOSAVE' ) && DOING_AUTOSAVE ) {
        return;
    }

    // Перевірка прав
    if ( ! current_user_can( 'edit_post', $post_id ) ) {
        return;
    }

    // Зберігаємо поля
    $fields = array(
        'promo_discount_type'  => 'sanitize_text_field',
        'promo_discount_value' => 'floatval',
        'promo_min_order'      => 'floatval',
        'promo_max_uses'       => 'intval',
        'promo_expiry_date'    => 'sanitize_text_field',
    );

    foreach ( $fields as $field => $sanitize ) {
        if ( isset( $_POST[ $field ] ) ) {
            update_post_meta( $post_id, '_' . $field, $sanitize( $_POST[ $field ] ) );
        }
    }

    // Checkbox для активності
    $is_active = isset( $_POST['promo_is_active'] ) ? '1' : '0';
    update_post_meta( $post_id, '_promo_is_active', $is_active );
}
add_action( 'save_post_promo_code', 'awesometheme_save_promo_code_meta' );

/**
 * Колонки в списку промокодів
 */
function awesometheme_promo_code_admin_columns( $columns ) {
    $new_columns = array(
        'cb'             => $columns['cb'],
        'title'          => 'Код',
        'discount'       => 'Знижка',
        'min_order'      => 'Мін. сума',
        'uses'           => 'Використань',
        'expiry'         => 'Діє до',
        'status'         => 'Статус',
        'date'           => 'Дата',
    );
    return $new_columns;
}
add_filter( 'manage_promo_code_posts_columns', 'awesometheme_promo_code_admin_columns' );

/**
 * Вміст колонок промокодів
 */
function awesometheme_promo_code_admin_column_content( $column, $post_id ) {
    $promo_data = awesometheme_get_promo_data( $post_id );

    switch ( $column ) {
        case 'discount':
            if ( $promo_data['discount_type'] === 'percent' ) {
                echo '<strong>' . esc_html( $promo_data['discount_value'] ) . '%</strong>';
            } else {
                echo '<strong>' . esc_html( $promo_data['discount_value'] ) . ' ₴</strong>';
            }
            break;

        case 'min_order':
            echo $promo_data['min_order'] > 0 ? esc_html( $promo_data['min_order'] ) . ' ₴' : '—';
            break;

        case 'uses':
            $max = $promo_data['max_uses'];
            $current = $promo_data['current_uses'];
            echo esc_html( $current ) . ( $max > 0 ? ' / ' . esc_html( $max ) : ' / ∞' );
            break;

        case 'expiry':
            $expiry = $promo_data['expiry_date'];
            if ( ! empty( $expiry ) ) {
                $date = strtotime( $expiry );
                echo date_i18n( 'd.m.Y', $date );
                if ( $date < strtotime( 'today' ) ) {
                    echo ' <span style="color: red;">(прострочено)</span>';
                }
            } else {
                echo '<span style="color: #666;">Безстроковий</span>';
            }
            break;

        case 'status':
            if ( $promo_data['is_active'] ) {
                echo '<span style="color: green; font-weight: bold;">✓ Активний</span>';
            } else {
                echo '<span style="color: #999;">Неактивний</span>';
            }
            break;
    }
}
add_action( 'manage_promo_code_posts_custom_column', 'awesometheme_promo_code_admin_column_content', 10, 2 );

/**
 * Сортування колонок
 */
function awesometheme_promo_code_sortable_columns( $columns ) {
    $columns['discount'] = 'discount';
    $columns['status'] = 'status';
    return $columns;
}
add_filter( 'manage_edit-promo_code_sortable_columns', 'awesometheme_promo_code_sortable_columns' );

