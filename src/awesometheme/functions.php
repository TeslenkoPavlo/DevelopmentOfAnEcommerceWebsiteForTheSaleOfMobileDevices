<?php
/**
 * Awesome Theme Functions
 *
 * Головний файл функцій теми.
 * Всі функції розбиті на модулі в папці inc/
 */

// =====================================================
// Підключення модулів
// =====================================================

// Налаштування теми
require_once get_template_directory() . '/inc/theme-setup.php';

// Custom Post Type: Phone
require_once get_template_directory() . '/inc/cpt-phones.php';

// Custom Post Type: Promo Codes
require_once get_template_directory() . '/inc/cpt-promo-codes.php';

// Навігаційні меню
require_once get_template_directory() . '/inc/nav-menus.php';

// Функції кошика
require_once get_template_directory() . '/inc/cart-functions.php';

// LiqPay інтеграція (замість WayForPay)
require_once get_template_directory() . '/inc/liqpay.php';

// Функції користувачів (авторизація, реєстрація)
require_once get_template_directory() . '/inc/user-functions.php';

// Кастомізації адмін-панелі
require_once get_template_directory() . '/inc/admin-customizations.php';

// Реєстрація AJAX дії для видалення замовлення
add_action('wp_ajax_delete_order', 'awesometheme_delete_order');
function awesometheme_delete_order() {
    // Перевірка nonce
    if (!isset($_POST['nonce']) || !wp_verify_nonce($_POST['nonce'], 'awesometheme_cart_nonce')) {
        wp_send_json_error('Невірний токен безпеки.');
    }

    if (!is_user_logged_in()) {
        wp_send_json_error('Ви не авторизовані.');
    }

    $current_user_id = get_current_user_id();
    $order_number = sanitize_text_field($_POST['order_number']);
    $user = wp_get_current_user();

    // Отримання всіх замовлень
    $all_orders = get_option('awesometheme_orders', array());

    if (!isset($all_orders[$order_number])) {
        wp_send_json_error('Замовлення не знайдено.');
    }

    // Перевіряємо чи замовлення належить користувачу
    $order = $all_orders[$order_number];
    $order_user_id = isset($order['user_id']) ? $order['user_id'] : 0;
    $order_email = isset($order['customer']['email']) ? $order['customer']['email'] : '';

    if ($order_user_id != $current_user_id && $order_email !== $user->user_email) {
        wp_send_json_error('Це замовлення не належить вам.');
    }

    // Видалення замовлення
    unset($all_orders[$order_number]);
    update_option('awesometheme_orders', $all_orders);

    wp_send_json_success();
}

// Реєстрація AJAX дії для видалення ВСІХ замовлень користувача
add_action('wp_ajax_delete_all_orders', 'awesometheme_delete_all_orders');
function awesometheme_delete_all_orders() {
    if (!isset($_POST['nonce']) || !wp_verify_nonce($_POST['nonce'], 'awesometheme_cart_nonce')) {
        wp_send_json_error('Невірний токен безпеки.');
    }

    if (!is_user_logged_in()) {
        wp_send_json_error('Ви не авторизовані.');
    }

    $current_user_id = get_current_user_id();
    $user = wp_get_current_user();

    $all_orders = get_option('awesometheme_orders', array());
    $updated_orders = array();

    // Залишаємо тільки замовлення інших користувачів
    foreach ($all_orders as $order_number => $order) {
        $order_user_id = isset($order['user_id']) ? $order['user_id'] : 0;
        $order_email = isset($order['customer']['email']) ? $order['customer']['email'] : '';

        if ($order_user_id != $current_user_id && $order_email !== $user->user_email) {
            $updated_orders[$order_number] = $order;
        }
    }

    update_option('awesometheme_orders', $updated_orders);
    wp_send_json_success();
}

// Обробка оплати визначена в inc/liqpay.php

// =====================================================
// Одноразова синхронізація user_login з user_email
// =====================================================
function awesometheme_sync_user_logins() {
    // Перевіряємо чи вже виконувалася синхронізація
    if ( get_option( 'awesometheme_user_logins_synced_v2' ) ) {
        return;
    }

    global $wpdb;

    // Отримуємо всіх користувачів
    $users = get_users( array( 'fields' => array( 'ID', 'user_login', 'user_email' ) ) );

    foreach ( $users as $user ) {
        // Якщо user_login не дорівнює user_email - оновлюємо
        if ( $user->user_login !== $user->user_email ) {
            $wpdb->update(
                $wpdb->users,
                array( 'user_login' => $user->user_email ),
                array( 'ID' => $user->ID )
            );
            // Очищуємо кеш користувача
            clean_user_cache( $user->ID );
        }
    }

    // Відмічаємо що синхронізація виконана
    update_option( 'awesometheme_user_logins_synced_v2', true );
}
add_action( 'init', 'awesometheme_sync_user_logins' );
add_filter('use_block_editor_for_post', '__return_false', 10);



