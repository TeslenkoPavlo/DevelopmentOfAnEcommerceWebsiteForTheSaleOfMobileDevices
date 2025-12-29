<?php
/**
 * Template Name: Оплата
 * Сторінка оплати через LiqPay
 */

get_header();

$order_number = isset( $_GET['order'] ) ? sanitize_text_field( $_GET['order'] ) : '';
$order = $order_number ? awesometheme_get_order( $order_number ) : null;

// Отримуємо всі налаштування текстів з ACF
$ui = get_field('payment_ui');
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item"><a href="<?php echo home_url( '/checkout/' ); ?>">Оформлення</a></li>
                <li class="breadcrumb-item active" aria-current="page">Оплата</li>
            </ol>
        </nav>

        <?php if ( ! $order ) : ?>
            <div class="text-center py-5">
                <i class="bi bi-exclamation-triangle display-1 text-warning"></i>

                <?php if ( ! empty( $ui['error_title'] ) ) : ?>
                    <h2 class="mt-3"><?php echo esc_html( $ui['error_title'] ); ?></h2>
                <?php endif; ?>

                <?php if ( ! empty( $ui['error_desc'] ) ) : ?>
                    <p class="text-muted"><?php echo nl2br( esc_html( $ui['error_desc'] ) ); ?></p>
                <?php endif; ?>

                <?php if ( ! empty( $ui['error_btn'] ) ) : ?>
                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-primary">
                        <i class="bi bi-bag"></i> <?php echo esc_html( $ui['error_btn'] ); ?>
                    </a>
                <?php endif; ?>
            </div>

        <?php elseif ( $order['status'] === 'paid' ) : ?>
            <div class="text-center py-5">
                <i class="bi bi-check-circle display-1 text-success"></i>

                <?php if ( ! empty( $ui['paid_title'] ) ) : ?>
                    <h2 class="mt-3"><?php echo esc_html( $ui['paid_title'] ); ?></h2>
                <?php endif; ?>

                <?php if ( ! empty( $ui['paid_desc'] ) ) : ?>
                    <p class="text-muted"><?php echo nl2br( esc_html( $ui['paid_desc'] ) ); ?></p>
                <?php endif; ?>

                <?php if ( ! empty( $ui['paid_btn'] ) ) : ?>
                    <a href="<?php echo home_url( '/payment-result/?order=' . $order_number ); ?>" class="btn btn-primary">
                        <i class="bi bi-receipt"></i> <?php echo esc_html( $ui['paid_btn'] ); ?>
                    </a>
                <?php endif; ?>
            </div>

        <?php else : ?>
            <div class="row justify-content-center">
                <div class="col-lg-6">
                    <div class="card shadow-sm">
                        <div class="card-header bg-success text-white">
                            <h4 class="mb-0">
                                <i class="bi bi-credit-card"></i>
                                <?php echo ! empty( $ui['card_header'] ) ? esc_html( $ui['card_header'] ) : ''; ?>
                            </h4>
                        </div>
                        <div class="card-body">

                            <div class="text-center mb-4">
                                <?php if ( ! empty( $ui['label_order_num'] ) ) : ?>
                                    <p class="text-muted mb-1"><?php echo esc_html( $ui['label_order_num'] ); ?></p>
                                <?php endif; ?>
                                <h5 class="text-primary">#<?php echo esc_html( $order_number ); ?></h5>
                            </div>

                            <div class="mb-4">
                                <?php if ( ! empty( $ui['label_items'] ) ) : ?>
                                    <h6 class="mb-3"><i class="bi bi-bag-check"></i> <?php echo esc_html( $ui['label_items'] ); ?></h6>
                                <?php endif; ?>

                                <?php foreach ( $order['items'] as $product_id => $quantity ) :
                                    $product = get_post( $product_id );
                                    $price = get_field( 'price', $product_id );
                                    $subtotal = $price ? floatval( $price ) * $quantity : 0;
                                    ?>
                                    <div class="d-flex justify-content-between mb-2">
                                    <span>
                                        <?php echo esc_html( $product->post_title ); ?>
                                        <small class="text-muted">x<?php echo $quantity; ?></small>
                                    </span>
                                        <span><?php echo number_format( $subtotal, 2 ); ?> ₴</span>
                                    </div>
                                <?php endforeach; ?>

                                <?php if ( $order['discount'] > 0 ) : ?>
                                    <div class="d-flex justify-content-between mb-2 text-success">
                                    <span>
                                        <?php
                                        // Виводимо лейбл знижки, тільки якщо він заданий
                                        if ( ! empty( $ui['label_discount'] ) ) {
                                            echo esc_html( $ui['label_discount'] ) . ' ';
                                        }
                                        echo $order['promo'] ? '(' . esc_html( $order['promo']['code'] ) . ')' : '';
                                        ?>
                                    </span>
                                        <span>-<?php echo number_format( $order['discount'], 2 ); ?> ₴</span>
                                    </div>
                                <?php endif; ?>

                                <hr>
                                <div class="d-flex justify-content-between">
                                    <?php if ( ! empty( $ui['label_total'] ) ) : ?>
                                        <strong class="h5"><?php echo esc_html( $ui['label_total'] ); ?></strong>
                                    <?php endif; ?>
                                    <strong class="h5 text-success"><?php echo number_format( $order['total'], 2 ); ?> ₴</strong>
                                </div>
                            </div>

                            <?php if ( ! empty( $ui['info_title'] ) || ! empty( $ui['info_text'] ) ) : ?>
                                <div class="alert alert-info mb-4">
                                    <?php if ( ! empty( $ui['info_title'] ) ) : ?>
                                        <h6 class="alert-heading"><i class="bi bi-shield-check"></i> <?php echo esc_html( $ui['info_title'] ); ?></h6>
                                    <?php endif; ?>

                                    <?php if ( ! empty( $ui['info_text'] ) ) : ?>
                                        <p class="mb-0"><?php echo nl2br( esc_html( $ui['info_text'] ) ); ?></p>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>

                            <div class="mb-4">
                                <?php echo awesometheme_liqpay_generate_form( $order_number, false ); ?>
                            </div>

                            <div class="text-center">
                                <?php if ( ! empty( $ui['back_btn'] ) ) : ?>
                                    <a href="<?php echo home_url( '/checkout/' ); ?>" class="btn btn-outline-secondary">
                                        <i class="bi bi-arrow-left"></i> <?php echo esc_html( $ui['back_btn'] ); ?>
                                    </a>
                                <?php endif; ?>
                            </div>

                            <?php if ( ! empty( $ui['secure_footer'] ) ) : ?>
                                <div class="text-center mt-4 pt-3 border-top">
                                    <p class="text-muted small mb-2"><?php echo esc_html( $ui['secure_footer'] ); ?></p>
                                    <i class="bi bi-shield-lock text-success" style="font-size: 1.5rem;"></i>
                                    <i class="bi bi-credit-card text-primary ms-2" style="font-size: 1.5rem;"></i>
                                </div>
                            <?php endif; ?>

                        </div>
                    </div>
                </div>
            </div>
        <?php endif; ?>

    </div>

<?php get_footer(); ?>