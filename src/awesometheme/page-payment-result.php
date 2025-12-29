<?php
/**
 * Template Name: Результат оплати
 * Сторінка результату оплати - обробляє відповідь від LiqPay
 */

// Запускаємо сесію на початку
if ( session_status() === PHP_SESSION_NONE && ! headers_sent() ) {
    session_start();
}

// Отримуємо параметри
$order_number = isset( $_GET['order'] ) ? sanitize_text_field( $_GET['order'] ) : '';
$status_param = isset( $_GET['status'] ) ? sanitize_text_field( $_GET['status'] ) : '';

// Якщо прийшли дані від LiqPay через POST
if ( isset( $_POST['data'] ) && isset( $_POST['signature'] ) ) {
    $liqpay = new AwesomeLiqPay( LIQPAY_PUBLIC_KEY, LIQPAY_PRIVATE_KEY );

    if ( $liqpay->verify_signature( $_POST['data'], $_POST['signature'] ) ) {
        $payment_data = $liqpay->decode_data( $_POST['data'] );

        if ( ! empty( $payment_data['order_id'] ) ) {
            $order_number = $payment_data['order_id'];
        }

        // Оновлюємо статус замовлення
        if ( isset( $payment_data['status'] ) ) {
            $liqpay_status = $payment_data['status'];
            $success_statuses = array( 'success', 'sandbox', 'wait_accept' );

            if ( in_array( $liqpay_status, $success_statuses ) ) {
                awesometheme_update_order_status( $order_number, 'paid', $payment_data );
                awesometheme_complete_order();
            }
        }
    }
}

// Отримуємо замовлення
$order = $order_number ? awesometheme_get_order( $order_number ) : null;

// Якщо замовлення в статусі pending і оплата карткою
if ( $order && $order['status'] === 'pending' && isset( $order['payment_method'] ) && $order['payment_method'] !== 'cod' ) {
    $is_paid_via_callback = get_option( 'liqpay_paid_' . $order_number, false );

    if ( $is_paid_via_callback ) {
        awesometheme_update_order_status( $order_number, 'paid', array( 'paid_via' => 'callback' ) );
        $order = awesometheme_get_order( $order_number );
        delete_option( 'liqpay_paid_' . $order_number );
    } else {
        if ( function_exists( 'awesometheme_check_liqpay_payment_status' ) ) {
            $api_check = awesometheme_check_liqpay_payment_status( $order_number );
            if ( $api_check ) {
                $order = awesometheme_get_order( $order_number );
            }
        }
    }
}

// Очищаємо кошик
if ( $order && $order['status'] === 'paid' ) {
    $cart = awesometheme_get_cart();
    if ( ! empty( $cart ) ) {
        awesometheme_complete_order();
    }
}

// Визначаємо статуси
$is_paid = ( $order && $order['status'] === 'paid' );
$is_pending = ( $order && $order['status'] === 'pending' );
$is_cod = ( $order && isset( $order['payment_method'] ) && $order['payment_method'] === 'cod' );
$is_success = $is_paid || ( $is_pending && $is_cod );
$is_declined = ( $order && $order['status'] === 'cancelled' );

// Метод оплати
$payment_method_label = '';
if ( $order ) {
    $payment_labels = array(
            'cod'       => 'Накладений платіж',
            'liqpay'    => 'Оплата карткою (LiqPay)',
            'wayforpay' => 'Оплата карткою (WayForPay)',
            'card'      => 'Оплата карткою',
    );
    $payment_method_label = $payment_labels[ $order['payment_method'] ] ?? $order['payment_method'];
}

get_header();
?>

    <div class="container py-5">

        <?php if ( ! $order ) : ?>
            <div class="text-center py-5">
                <i class="bi bi-question-circle display-1 text-warning"></i>

                <?php if ( $text = get_field('error_title') ) : ?>
                    <h2 class="mt-3"><?php echo esc_html( $text ); ?></h2>
                <?php endif; ?>

                <?php if ( $text = get_field('error_desc') ) : ?>
                    <p class="text-muted"><?php echo nl2br( esc_html( $text ) ); ?></p>
                <?php endif; ?>

                <?php if ( $text = get_field('error_btn') ) : ?>
                    <a href="<?php echo home_url(); ?>" class="btn btn-primary">
                        <i class="bi bi-house"></i> <?php echo esc_html( $text ); ?>
                    </a>
                <?php endif; ?>
            </div>

        <?php elseif ( $is_declined ) : ?>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card shadow-sm border-danger">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-x-circle display-1 text-danger"></i>

                            <?php if ( $text = get_field('declined_title') ) : ?>
                                <h2 class="mt-3 text-danger"><?php echo esc_html( $text ); ?></h2>
                            <?php endif; ?>

                            <?php if ( $text = get_field('declined_desc') ) : ?>
                                <p class="text-muted mb-4"><?php echo nl2br( esc_html( $text ) ); ?></p>
                            <?php endif; ?>

                            <div class="d-flex justify-content-center gap-3 flex-wrap">
                                <?php if ( $text = get_field('declined_btn_retry') ) : ?>
                                    <a href="<?php echo home_url( '/payment/?order=' . $order_number ); ?>" class="btn btn-primary">
                                        <i class="bi bi-arrow-repeat"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>

                                <?php if ( $text = get_field('declined_btn_change') ) : ?>
                                    <a href="<?php echo home_url( '/checkout/' ); ?>" class="btn btn-outline-secondary">
                                        <i class="bi bi-arrow-left"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <?php elseif ( $is_success ) : ?>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card shadow-sm border-success">
                        <div class="card-body text-center py-5">

                            <?php if ( $is_paid ) : ?>
                                <i class="bi bi-check-circle display-1 text-success"></i>

                                <?php if ( $text = get_field('success_paid_title') ) : ?>
                                    <h2 class="mt-3 text-success"><?php echo esc_html( $text ); ?></h2>
                                <?php endif; ?>

                                <p class="text-muted">
                                    <i class="bi bi-credit-card"></i> <?php echo esc_html( $payment_method_label ); ?>
                                </p>

                            <?php else : ?>
                                <i class="bi bi-clock display-1 text-primary"></i>

                                <?php if ( $text = get_field('success_order_title') ) : ?>
                                    <h2 class="mt-3 text-primary"><?php echo esc_html( $text ); ?></h2>
                                <?php endif; ?>

                                <?php if ( $is_cod && ( $text = get_field('success_cod_desc') ) ) : ?>
                                    <p class="text-muted">
                                        <i class="bi bi-cash"></i> <?php echo esc_html( $text ); ?>
                                    </p>
                                <?php endif; ?>
                            <?php endif; ?>

                            <p class="lead mb-4">
                                <?php if ( $text = get_field('success_thank_you') ) : ?>
                                    <?php echo esc_html( $text ); ?><br>
                                <?php endif; ?>
                                Номер замовлення: <strong>#<?php echo esc_html( $order_number ); ?></strong>
                            </p>

                            <div class="text-start mt-4 p-4 bg-light rounded">
                                <?php if ( $text = get_field('details_header') ) : ?>
                                    <h5 class="mb-3"><i class="bi bi-bag-check"></i> <?php echo esc_html( $text ); ?></h5>
                                <?php endif; ?>

                                <div class="mb-3">
                                    <?php if ( $text = get_field('label_products') ) : ?>
                                        <strong><?php echo esc_html( $text ); ?></strong>
                                    <?php endif; ?>

                                    <?php foreach ( $order['items'] as $product_id => $quantity ) :
                                        $product = get_post( $product_id );
                                        $price = get_field( 'price', $product_id );
                                        $subtotal = $price ? floatval( $price ) * $quantity : 0;
                                        ?>
                                        <div class="d-flex justify-content-between small mt-1">
                                            <span><?php echo esc_html( $product ? $product->post_title : 'Товар #' . $product_id ); ?> x<?php echo $quantity; ?></span>
                                            <span><?php echo number_format( $subtotal, 2 ); ?> ₴</span>
                                        </div>
                                    <?php endforeach; ?>
                                </div>

                                <?php if ( $order['discount'] > 0 ) : ?>
                                    <div class="d-flex justify-content-between small text-success">
                                        <span><?php if ( $text = get_field('label_discount') ) echo esc_html( $text ); ?></span>
                                        <span>-<?php echo number_format( $order['discount'], 2 ); ?> ₴</span>
                                    </div>
                                <?php endif; ?>

                                <hr>
                                <div class="d-flex justify-content-between">
                                    <?php if ( $text = get_field('label_total') ) : ?>
                                        <strong><?php echo esc_html( $text ); ?></strong>
                                    <?php endif; ?>
                                    <strong class="text-success"><?php echo number_format( $order['total'], 2 ); ?> ₴</strong>
                                </div>

                                <hr>
                                <div class="small">
                                    <?php if ( $text = get_field('label_payment') ) : ?>
                                        <strong><?php echo esc_html( $text ); ?></strong>
                                    <?php endif; ?>
                                    <?php echo esc_html( $payment_method_label ); ?>

                                    <?php if ( $is_paid && ( $text = get_field('badge_paid') ) ) : ?>
                                        <span class="badge bg-success ms-2"><?php echo esc_html( $text ); ?></span>
                                    <?php endif; ?>
                                </div>

                                <div class="small mt-2">
                                    <?php if ( $text = get_field('label_delivery') ) : ?>
                                        <strong><?php echo esc_html( $text ); ?></strong>
                                    <?php endif; ?>

                                    <?php
                                    $delivery_labels = array(
                                            'nova_poshta'         => 'Нова Пошта',
                                            'nova_poshta_courier' => 'Кур\'єрська доставка (Нова Пошта)',
                                            'ukr_poshta'          => 'Укрпошта',
                                            'pickup'              => 'Самовивіз',
                                    );
                                    echo esc_html( $delivery_labels[ $order['delivery']['method'] ] ?? $order['delivery']['method'] );
                                    if ( ! empty( $order['delivery']['city'] ) ) {
                                        echo ', ' . esc_html( $order['delivery']['city'] );
                                    }
                                    if ( ! empty( $order['delivery']['warehouse'] ) ) {
                                        echo ', ' . esc_html( $order['delivery']['warehouse'] );
                                    }
                                    ?>
                                </div>
                            </div>

                            <div class="mt-4 d-flex justify-content-center gap-3 flex-wrap">
                                <?php if ( is_user_logged_in() && ( $text = get_field('btn_my_orders') ) ) : ?>
                                    <a href="<?php echo home_url( '/my-account/?tab=orders' ); ?>" class="btn btn-primary">
                                        <i class="bi bi-person"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>

                                <?php if ( $text = get_field('btn_continue') ) : ?>
                                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-outline-primary">
                                        <i class="bi bi-bag"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <?php elseif ( $is_pending && ! $is_cod ) : ?>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card shadow-sm border-warning">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-hourglass-split display-1 text-warning"></i>

                            <?php if ( $text = get_field('pending_title') ) : ?>
                                <h2 class="mt-3 text-warning"><?php echo esc_html( $text ); ?></h2>
                            <?php endif; ?>

                            <p class="text-muted mb-4">
                                Замовлення #<?php echo esc_html( $order_number ); ?>
                                <?php if ( $text = get_field('pending_suffix') ) echo esc_html( $text ); ?>
                            </p>

                            <div class="d-flex justify-content-center gap-3 flex-wrap">
                                <?php if ( $text = get_field('pending_btn_pay') ) : ?>
                                    <a href="<?php echo home_url( '/payment/?order=' . $order_number ); ?>" class="btn btn-success">
                                        <i class="bi bi-credit-card"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>

                                <?php if ( $text = get_field('pending_btn_home') ) : ?>
                                    <a href="<?php echo home_url(); ?>" class="btn btn-outline-secondary">
                                        <i class="bi bi-house"></i> <?php echo esc_html( $text ); ?>
                                    </a>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <?php else : ?>
            <div class="text-center py-5">
                <i class="bi bi-info-circle display-1 text-info"></i>

                <?php if ( $text = get_field('default_title') ) : ?>
                    <h2 class="mt-3"><?php echo esc_html( $text ); ?></h2>
                <?php endif; ?>

                <p class="text-muted">
                    Замовлення #<?php echo esc_html( $order_number ); ?><br>
                    Статус: <?php echo esc_html( $order['status'] ?? 'невідомо' ); ?>
                </p>

                <?php if ( $text = get_field('default_btn') ) : ?>
                    <a href="<?php echo home_url(); ?>" class="btn btn-primary">
                        <i class="bi bi-house"></i> <?php echo esc_html( $text ); ?>
                    </a>
                <?php endif; ?>
            </div>
        <?php endif; ?>

    </div>

<?php get_footer(); ?>