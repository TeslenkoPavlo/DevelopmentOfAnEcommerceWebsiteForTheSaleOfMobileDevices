<?php
/**
 * LiqPay Payment Integration
 *
 * Інтеграція платіжної системи LiqPay
 * Документація: https://www.liqpay.ua/documentation
 */

// =====================================================
// Завантаження автолоадера Composer та змінних середовища
// =====================================================

// Підключаємо автолоадер Composer
$autoload_path = dirname( __DIR__, 5 ) . '/vendor/autoload.php';
if ( file_exists( $autoload_path ) ) {
    require_once $autoload_path;
}

// Завантажуємо змінні середовища з .env файлу
$env_path = dirname( __DIR__, 5 );
if ( class_exists( 'Dotenv\Dotenv' ) && file_exists( $env_path . '/.env' ) ) {
    $dotenv = Dotenv\Dotenv::createImmutable( $env_path );
    $dotenv->load();
}

// =====================================================
// Налаштування LiqPay
// =====================================================

define( 'LIQPAY_PUBLIC_KEY', $_ENV['LIQPAY_PUBLIC_KEY'] ?? '' );
define( 'LIQPAY_PRIVATE_KEY', $_ENV['LIQPAY_PRIVATE_KEY'] ?? '' );
define( 'LIQPAY_API_URL', $_ENV['LIQPAY_API_URL'] ?? 'https://www.liqpay.ua/api/3/checkout' );

// =====================================================
// Клас LiqPay
// =====================================================

class AwesomeLiqPay {

    private $public_key;
    private $private_key;

    public function __construct( $public_key, $private_key ) {
        $this->public_key = $public_key;
        $this->private_key = $private_key;
    }

    /**
     * Генерувати data для форми
     */
    public function encode_data( $params ) {
        return base64_encode( json_encode( $params ) );
    }

    /**
     * Генерувати підпис
     */
    public function generate_signature( $data ) {
        return base64_encode( sha1( $this->private_key . $data . $this->private_key, true ) );
    }

    /**
     * Перевірити підпис callback
     */
    public function verify_signature( $data, $signature ) {
        return $this->generate_signature( $data ) === $signature;
    }

    /**
     * Декодувати data з callback
     */
    public function decode_data( $data ) {
        return json_decode( base64_decode( $data ), true );
    }

    /**
     * Перевірити статус платежу через API
     */
    public function check_payment_status( $order_id ) {
        $params = array(
            'action'     => 'status',
            'version'    => '3',
            'public_key' => $this->public_key,
            'order_id'   => $order_id,
        );

        $data = $this->encode_data( $params );
        $signature = $this->generate_signature( $data );

        $response = wp_remote_post( 'https://www.liqpay.ua/api/request', array(
            'body' => array(
                'data'      => $data,
                'signature' => $signature,
            ),
            'timeout' => 30,
        ));

        if ( is_wp_error( $response ) ) {
            return false;
        }

        $body = wp_remote_retrieve_body( $response );
        return json_decode( $body, true );
    }
}

/**
 * Перевірити статус оплати замовлення через LiqPay API
 */
function awesometheme_check_liqpay_payment_status( $order_number ) {
    $liqpay = new AwesomeLiqPay( LIQPAY_PUBLIC_KEY, LIQPAY_PRIVATE_KEY );
    $result = $liqpay->check_payment_status( $order_number );

    if ( $result && isset( $result['status'] ) ) {
        $success_statuses = array( 'success', 'sandbox', 'wait_accept' );

        if ( in_array( $result['status'], $success_statuses ) ) {
            // Оновлюємо статус замовлення
            $payment_info = array(
                'liqpay_status'  => $result['status'],
                'transaction_id' => $result['transaction_id'] ?? '',
                'amount'         => $result['amount'] ?? 0,
                'payment_time'   => current_time( 'mysql' ),
            );
            awesometheme_update_order_status( $order_number, 'paid', $payment_info );
            return true;
        }
    }

    return false;
}

// =====================================================
// Функції для роботи з замовленнями
// =====================================================

/**
 * Зберегти замовлення в базу даних
 */
function awesometheme_save_order( $order_data ) {
    // Генеруємо унікальний номер замовлення
    $order_number = 'ORDER_' . time() . '_' . wp_rand( 1000, 9999 );

    $orders = get_option( 'awesometheme_orders', array() );

    $order = array(
        'order_number'   => $order_number,
        'user_id'        => get_current_user_id(),
        'status'         => 'pending',
        'customer'       => $order_data['customer'],
        'delivery'       => $order_data['delivery'],
        'payment_method' => $order_data['payment'],
        'comment'        => $order_data['comment'],
        'items'          => $order_data['items'],
        'subtotal'       => $order_data['subtotal'],
        'discount'       => $order_data['discount'],
        'total'          => $order_data['total'],
        'promo'          => $order_data['promo'],
        'created_at'     => current_time( 'mysql' ),
        'updated_at'     => current_time( 'mysql' ),
        'payment_info'   => array(),
    );

    $orders[ $order_number ] = $order;
    update_option( 'awesometheme_orders', $orders );

    return $order_number;
}

/**
 * Отримати замовлення за номером
 */
function awesometheme_get_order( $order_number ) {
    $orders = get_option( 'awesometheme_orders', array() );
    return isset( $orders[ $order_number ] ) ? $orders[ $order_number ] : null;
}

/**
 * Отримати всі замовлення користувача
 * Показуємо тільки:
 * - Оплачені замовлення (paid)
 * - Замовлення з накладеним платежем (cod) - навіть якщо pending
 * - Виконані замовлення (completed)
 * - Скасовані замовлення (cancelled)
 * НЕ показуємо pending замовлення з онлайн оплатою (liqpay, wayforpay)
 */
function awesometheme_get_user_orders( $user_id = null ) {
    if ( ! $user_id ) {
        $user_id = get_current_user_id();
    }

    if ( ! $user_id ) {
        return array();
    }

    $all_orders = get_option( 'awesometheme_orders', array() );
    $user_orders = array();

    foreach ( $all_orders as $order_number => $order ) {
        $order_user_id = isset( $order['user_id'] ) ? $order['user_id'] : 0;
        $order_email = isset( $order['customer']['email'] ) ? $order['customer']['email'] : '';

        $user = get_user_by( 'ID', $user_id );

        // Перевіряємо чи замовлення належить користувачу
        if ( $order_user_id == $user_id || ( $user && $order_email === $user->user_email ) ) {
            $status = isset( $order['status'] ) ? $order['status'] : 'pending';
            $payment_method = isset( $order['payment_method'] ) ? $order['payment_method'] : '';

            // Показуємо замовлення якщо:
            // 1. Статус не pending (оплачено, виконано, скасовано)
            // 2. Або якщо pending і метод оплати - накладений платіж (cod)
            if ( $status !== 'pending' || $payment_method === 'cod' ) {
                $user_orders[ $order_number ] = $order;
            }
        }
    }

    uasort( $user_orders, function( $a, $b ) {
        return strtotime( $b['created_at'] ) - strtotime( $a['created_at'] );
    });

    return $user_orders;
}

/**
 * Оновити статус замовлення
 */
function awesometheme_update_order_status( $order_number, $status, $payment_info = array() ) {
    $orders = get_option( 'awesometheme_orders', array() );

    if ( isset( $orders[ $order_number ] ) ) {
        $orders[ $order_number ]['status'] = $status;
        $orders[ $order_number ]['updated_at'] = current_time( 'mysql' );

        if ( ! empty( $payment_info ) ) {
            $orders[ $order_number ]['payment_info'] = $payment_info;
        }

        update_option( 'awesometheme_orders', $orders );
        return true;
    }

    return false;
}

// =====================================================
// LiqPay - Генерація форми оплати
// =====================================================

/**
 * Підготувати дані для LiqPay
 */
function awesometheme_liqpay_prepare_data( $order_number ) {
    $order = awesometheme_get_order( $order_number );

    if ( ! $order ) {
        return false;
    }

    // Формуємо опис замовлення
    $description_items = array();
    foreach ( $order['items'] as $product_id => $quantity ) {
        $product = get_post( $product_id );
        if ( $product ) {
            $description_items[] = $product->post_title . ' x' . $quantity;
        }
    }
    $description = 'Замовлення #' . $order_number . ': ' . implode( ', ', $description_items );

    // Обмежуємо довжину опису
    if ( strlen( $description ) > 200 ) {
        $description = substr( $description, 0, 197 ) . '...';
    }

    $params = array(
        'action'         => 'pay',
        'amount'         => $order['total'],
        'currency'       => 'UAH',
        'description'    => $description,
        'order_id'       => $order_number,
        'version'        => '3',
        'public_key'     => LIQPAY_PUBLIC_KEY,
        'language'       => 'uk',
        'sandbox'        => '1', // Тестовий режим
        'result_url'     => home_url( '/payment-result/?order=' . $order_number ),
        'server_url'     => home_url( '/wp-json/awesometheme/v1/liqpay-callback' ),
    );

    return $params;
}

/**
 * Генерувати HTML форму для LiqPay
 */
function awesometheme_liqpay_generate_form( $order_number, $auto_submit = false ) {
    $params = awesometheme_liqpay_prepare_data( $order_number );

    if ( ! $params ) {
        return '<p class="alert alert-danger">Помилка: замовлення не знайдено</p>';
    }

    $liqpay = new AwesomeLiqPay( LIQPAY_PUBLIC_KEY, LIQPAY_PRIVATE_KEY );
    $data = $liqpay->encode_data( $params );
    $signature = $liqpay->generate_signature( $data );

    $html = '<form id="liqpayForm" method="POST" action="' . LIQPAY_API_URL . '" accept-charset="utf-8">';
    $html .= '<input type="hidden" name="data" value="' . esc_attr( $data ) . '">';
    $html .= '<input type="hidden" name="signature" value="' . esc_attr( $signature ) . '">';
    $html .= '<button type="submit" class="btn btn-success btn-lg w-100">';
    $html .= '<i class="bi bi-credit-card me-2"></i> Оплатити ' . number_format( $params['amount'], 2 ) . ' ₴';
    $html .= '</button>';
    $html .= '</form>';

    if ( $auto_submit ) {
        $html .= '<script>document.getElementById("liqpayForm").submit();</script>';
    }

    return $html;
}

/**
 * Генерувати HTML віджет LiqPay (inline форма)
 */
function awesometheme_liqpay_generate_widget( $order_number ) {
    $params = awesometheme_liqpay_prepare_data( $order_number );

    if ( ! $params ) {
        return '<p class="alert alert-danger">Помилка: замовлення не знайдено</p>';
    }

    $liqpay = new AwesomeLiqPay( LIQPAY_PUBLIC_KEY, LIQPAY_PRIVATE_KEY );
    $data = $liqpay->encode_data( $params );
    $signature = $liqpay->generate_signature( $data );

    $html = '<div id="liqpay_checkout"></div>';
    $html .= '<script src="//static.liqpay.ua/libjs/checkout.js"></script>';
    $html .= '<script>
        window.LiqPayCheckoutCallback = function() {
            LiqPayCheckout.init({
                data: "' . $data . '",
                signature: "' . $signature . '",
                embedTo: "#liqpay_checkout",
                language: "uk",
                mode: "embed"
            }).on("liqpay.callback", function(data){
                console.log("LiqPay callback:", data);
                if (data.status === "success" || data.status === "sandbox") {
                    window.location.href = "' . home_url( '/payment-result/?order=' . $order_number ) . '&status=success";
                }
            }).on("liqpay.ready", function(data){
                console.log("LiqPay ready");
            }).on("liqpay.close", function(data){
                console.log("LiqPay closed");
            });
        };
    </script>';

    return $html;
}

// =====================================================
// REST API Endpoint для LiqPay Callback
// =====================================================

/**
 * Реєстрація REST API endpoint
 */
function awesometheme_register_liqpay_rest_routes() {
    register_rest_route( 'awesometheme/v1', '/liqpay-callback', array(
        'methods'             => array( 'POST', 'GET' ),
        'callback'            => 'awesometheme_liqpay_callback_handler',
        'permission_callback' => '__return_true',
    ));
}
add_action( 'rest_api_init', 'awesometheme_register_liqpay_rest_routes' );

/**
 * Обробник callback від LiqPay
 */
function awesometheme_liqpay_callback_handler( $request ) {
    error_log( '=== LiqPay Callback START ===' );

    $data = isset( $_POST['data'] ) ? $_POST['data'] : '';
    $signature = isset( $_POST['signature'] ) ? $_POST['signature'] : '';

    error_log( 'LiqPay Data: ' . $data );
    error_log( 'LiqPay Signature: ' . $signature );

    if ( empty( $data ) || empty( $signature ) ) {
        error_log( 'LiqPay Callback: Missing data or signature' );
        return new WP_REST_Response( array( 'error' => 'Missing data' ), 400 );
    }

    $liqpay = new AwesomeLiqPay( LIQPAY_PUBLIC_KEY, LIQPAY_PRIVATE_KEY );

    // Перевіряємо підпис
    if ( ! $liqpay->verify_signature( $data, $signature ) ) {
        error_log( 'LiqPay Callback: Invalid signature' );
        return new WP_REST_Response( array( 'error' => 'Invalid signature' ), 400 );
    }

    // Декодуємо дані
    $payment_data = $liqpay->decode_data( $data );
    error_log( 'LiqPay Payment Data: ' . print_r( $payment_data, true ) );

    $order_id = isset( $payment_data['order_id'] ) ? $payment_data['order_id'] : '';
    $status = isset( $payment_data['status'] ) ? $payment_data['status'] : '';
    $amount = isset( $payment_data['amount'] ) ? $payment_data['amount'] : 0;
    $transaction_id = isset( $payment_data['transaction_id'] ) ? $payment_data['transaction_id'] : '';

    error_log( "LiqPay: Order=$order_id, Status=$status, Amount=$amount" );

    if ( empty( $order_id ) ) {
        error_log( 'LiqPay Callback: No order_id' );
        return new WP_REST_Response( array( 'error' => 'No order_id' ), 400 );
    }

    // Визначаємо статус замовлення
    // Статуси LiqPay: success, sandbox, failure, error, reversed, etc.
    $success_statuses = array( 'success', 'sandbox', 'wait_accept' );
    $fail_statuses = array( 'failure', 'error', 'reversed' );

    $payment_info = array(
        'liqpay_status'    => $status,
        'transaction_id'   => $transaction_id,
        'amount'           => $amount,
        'payment_time'     => current_time( 'mysql' ),
        'raw_data'         => $payment_data,
    );

    if ( in_array( $status, $success_statuses ) ) {
        awesometheme_update_order_status( $order_id, 'paid', $payment_info );
        error_log( "LiqPay: Order $order_id marked as PAID" );

        // Зберігаємо прапорець оплати
        update_option( 'liqpay_paid_' . $order_id, true );
    } elseif ( in_array( $status, $fail_statuses ) ) {
        awesometheme_update_order_status( $order_id, 'cancelled', $payment_info );
        error_log( "LiqPay: Order $order_id marked as CANCELLED" );
    } else {
        awesometheme_update_order_status( $order_id, 'processing', $payment_info );
        error_log( "LiqPay: Order $order_id marked as PROCESSING (status: $status)" );
    }

    error_log( '=== LiqPay Callback END ===' );

    return new WP_REST_Response( array( 'status' => 'ok' ), 200 );
}

// =====================================================
// AJAX обробники для оформлення замовлення
// =====================================================

/**
 * Обробник створення замовлення
 */
function awesometheme_ajax_create_order() {
    // Запускаємо сесію
    if ( session_status() === PHP_SESSION_NONE && ! headers_sent() ) {
        session_start();
    }

    check_ajax_referer( 'awesometheme_cart_nonce', 'nonce' );

    // Перевірка обов'язкових полів (телефон необов'язковий)
    $required = array( 'first_name', 'last_name', 'email' );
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

    // Перевірка доставки
    $delivery_method = sanitize_text_field( $_POST['delivery'] ?? 'nova_poshta' );
    if ( $delivery_method !== 'pickup' ) {
        if ( empty( $_POST['city'] ) || empty( $_POST['warehouse'] ) ) {
            wp_send_json_error( array( 'message' => 'Вкажіть адресу доставки' ) );
        }
    }

    // Дані замовлення
    $order_data = array(
        'customer' => array(
            'first_name' => sanitize_text_field( $_POST['first_name'] ),
            'last_name'  => sanitize_text_field( $_POST['last_name'] ),
            'email'      => sanitize_email( $_POST['email'] ),
            'phone'      => ! empty( $_POST['phone'] ) ? sanitize_text_field( $_POST['phone'] ) : 'Не вказано',
        ),
        'delivery' => array(
            'method'    => $delivery_method,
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

    // Зберігаємо замовлення
    $order_number = awesometheme_save_order( $order_data );

    // Зберігаємо номер замовлення в сесії
    $_SESSION['current_order'] = $order_number;

    // Визначаємо, куди редиректити
    $payment_method = $order_data['payment'];

    if ( $payment_method === 'liqpay' || $payment_method === 'wayforpay' || $payment_method === 'card' ) {
        // Онлайн оплата - редирект на сторінку оплати
        wp_send_json_success( array(
            'message'      => 'Замовлення створено! Перенаправляємо на оплату...',
            'redirect'     => home_url( '/payment/?order=' . $order_number ),
            'order_number' => $order_number,
        ));
    } else {
        // Накладений платіж - завершуємо замовлення одразу
        awesometheme_complete_order();

        wp_send_json_success( array(
            'message'      => 'Замовлення успішно оформлено!',
            'redirect'     => home_url( '/payment-result/?order=' . $order_number ),
            'order_number' => $order_number,
        ));
    }
}
add_action( 'wp_ajax_create_order', 'awesometheme_ajax_create_order' );
add_action( 'wp_ajax_nopriv_create_order', 'awesometheme_ajax_create_order' );

// =====================================================
// Завершення замовлення
// =====================================================

// Функція awesometheme_complete_order() визначена в cart-functions.php

// =====================================================
// Генерація квитанції
// =====================================================

/**
 * Генерувати HTML квитанцію
 */
function awesometheme_generate_receipt_html( $order, $order_number ) {
    $status_labels = array(
        'pending'    => 'Очікує оплати',
        'processing' => 'В обробці',
        'paid'       => 'Оплачено',
        'completed'  => 'Виконано',
        'cancelled'  => 'Скасовано',
    );

    $payment_labels = array(
        'cod'       => 'Накладений платіж',
        'card'      => 'Оплата карткою',
        'liqpay'    => 'Оплата карткою (LiqPay)',
        'wayforpay' => 'Оплата карткою (WayForPay)',
    );

    $is_paid = ( $order['status'] === 'paid' );
    $payment_date = $is_paid ? $order['updated_at'] : '';
    $transaction_id = isset( $order['payment_info']['transaction_id'] ) ? $order['payment_info']['transaction_id'] : 'N/A';

    $html = '<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Квитанція #' . esc_html( $order_number ) . '</title>
    <style>
        @page { size: A4; margin: 20mm; }
        @media print { body { -webkit-print-color-adjust: exact; print-color-adjust: exact; } .print-btn { display: none; } }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; font-size: 14px; line-height: 1.6; color: #333; background: #fff; }
        .receipt { max-width: 800px; margin: 0 auto; padding: 30px; }
        .header { text-align: center; margin-bottom: 30px; padding-bottom: 20px; border-bottom: 2px solid #0d6efd; }
        .logo { font-size: 24px; font-weight: bold; color: #0d6efd; }
        .receipt-title { font-size: 18px; color: #666; margin-top: 10px; }
        .status-badge { display: inline-block; padding: 5px 15px; border-radius: 20px; font-weight: bold; margin-top: 10px; }
        .status-paid { background: #d4edda; color: #155724; }
        .status-pending { background: #fff3cd; color: #856404; }
        .section { margin-bottom: 25px; }
        .section-title { font-size: 16px; font-weight: bold; color: #0d6efd; margin-bottom: 10px; border-bottom: 1px solid #dee2e6; padding-bottom: 5px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #dee2e6; }
        th { background: #f8f9fa; }
        .text-right { text-align: right; }
        .totals { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-top: 15px; }
        .total-row { display: flex; justify-content: space-between; margin-bottom: 5px; }
        .total-row.final { font-size: 18px; font-weight: bold; color: #0d6efd; border-top: 2px solid #0d6efd; padding-top: 10px; margin-top: 10px; }
        .stamp { display: inline-block; border: 3px solid #28a745; color: #28a745; padding: 10px 25px; border-radius: 10px; font-weight: bold; font-size: 16px; transform: rotate(-5deg); margin: 20px 0; }
        .print-btn { display: block; margin: 20px auto; padding: 10px 30px; background: #0d6efd; color: #fff; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; }
        .footer { margin-top: 30px; text-align: center; color: #666; font-size: 12px; }
    </style>
</head>
<body>
    <div class="receipt">
        <div class="header">
            <div class="logo">' . esc_html( get_bloginfo( 'name' ) ) . '</div>
            <div class="receipt-title">КВИТАНЦІЯ #' . esc_html( $order_number ) . '</div>
            <span class="status-badge ' . ( $is_paid ? 'status-paid' : 'status-pending' ) . '">' . esc_html( $status_labels[ $order['status'] ] ?? $order['status'] ) . '</span>
        </div>';

    if ( $is_paid ) {
        $html .= '<div style="text-align: center;"><div class="stamp">✓ ОПЛАЧЕНО</div></div>';
    }

    $html .= '
        <div class="section">
            <div class="section-title">Інформація про замовлення</div>
            <p><strong>Дата:</strong> ' . esc_html( date_i18n( 'd.m.Y H:i', strtotime( $order['created_at'] ) ) ) . '</p>
            <p><strong>Спосіб оплати:</strong> ' . esc_html( $payment_labels[ $order['payment_method'] ] ?? $order['payment_method'] ) . '</p>';

    if ( $is_paid && $transaction_id !== 'N/A' ) {
        $html .= '<p><strong>ID транзакції:</strong> ' . esc_html( $transaction_id ) . '</p>';
    }

    $html .= '</div>
        
        <div class="section">
            <div class="section-title">Покупець</div>
            <p><strong>ПІБ:</strong> ' . esc_html( $order['customer']['first_name'] . ' ' . $order['customer']['last_name'] ) . '</p>
            <p><strong>Email:</strong> ' . esc_html( $order['customer']['email'] ) . '</p>
            <p><strong>Телефон:</strong> ' . esc_html( $order['customer']['phone'] ) . '</p>
        </div>

        <div class="section">
            <div class="section-title">Товари</div>
            <table>
                <thead>
                    <tr>
                        <th>Найменування</th>
                        <th class="text-right">Ціна</th>
                        <th class="text-right">К-сть</th>
                        <th class="text-right">Сума</th>
                    </tr>
                </thead>
                <tbody>';

    foreach ( $order['items'] as $product_id => $quantity ) {
        $product = get_post( $product_id );
        $price = get_field( 'price', $product_id );
        $subtotal = $price ? floatval( $price ) * $quantity : 0;

        $html .= '<tr>
            <td>' . esc_html( $product ? $product->post_title : 'Товар #' . $product_id ) . '</td>
            <td class="text-right">' . number_format( floatval( $price ), 2 ) . ' ₴</td>
            <td class="text-right">' . esc_html( $quantity ) . '</td>
            <td class="text-right">' . number_format( $subtotal, 2 ) . ' ₴</td>
        </tr>';
    }

    $html .= '</tbody></table>
            <div class="totals">
                <div class="total-row"><span>Сума товарів:</span><span>' . number_format( $order['subtotal'], 2 ) . ' ₴</span></div>';

    if ( $order['discount'] > 0 ) {
        $html .= '<div class="total-row" style="color: #28a745;"><span>Знижка:</span><span>-' . number_format( $order['discount'], 2 ) . ' ₴</span></div>';
    }

    $html .= '<div class="total-row final"><span>ВСЬОГО:</span><span>' . number_format( $order['total'], 2 ) . ' ₴</span></div>
            </div>
        </div>
        
        <div class="footer">
            <p>Дякуємо за покупку!</p>
            <p>' . esc_html( get_bloginfo( 'name' ) ) . '</p>
        </div>
        
        <button class="print-btn" onclick="window.print()">🖨️ Друкувати</button>
    </div>
</body>
</html>';

    return $html;
}

