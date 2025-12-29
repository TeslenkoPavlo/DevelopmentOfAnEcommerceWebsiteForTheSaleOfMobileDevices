<?php
/**
 * Template Name: Кошик
 * Сторінка кошика
 */

get_header();

// Отримуємо групи полів ACF
$login_section = get_field( 'login_section' );
$empty_section = get_field( 'empty_section' );
$ui_labels     = get_field( 'ui_labels' );

// Перевіряємо чи користувач залогінений
if ( ! is_user_logged_in() ) :
    $login_url = home_url( '/login/' );
    ?>
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 text-center">
                <i class="bi bi-cart3 display-1 text-muted mb-4"></i>

                <?php if ( ! empty( $login_section['title'] ) ) : ?>
                    <h2 class="mb-3"><?php echo esc_html( $login_section['title'] ); ?></h2>
                <?php endif; ?>

                <?php if ( ! empty( $login_section['text'] ) ) : ?>
                    <p class="text-muted mb-4">
                        <?php echo nl2br( esc_html( $login_section['text'] ) ); ?>
                    </p>
                <?php endif; ?>

                <div class="d-flex gap-3 justify-content-center">
                    <a href="<?php echo esc_url( $login_url ); ?>" class="btn btn-primary btn-lg">
                        <i class="bi bi-box-arrow-in-right me-2"></i>
                        <?php echo ! empty( $login_section['btn_login_label'] ) ? esc_html( $login_section['btn_login_label'] ) : ''; ?>
                    </a>
                    <a href="<?php echo esc_url( $login_url . '#register' ); ?>" class="btn btn-outline-primary btn-lg">
                        <i class="bi bi-person-plus me-2"></i>
                        <?php echo ! empty( $login_section['btn_register_label'] ) ? esc_html( $login_section['btn_register_label'] ) : ''; ?>
                    </a>
                </div>
            </div>
        </div>
    </div>
    <?php
    get_footer();
    return;
endif;

$cart = awesometheme_get_cart();
$cart_total = awesometheme_get_cart_total();
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item active" aria-current="page">
                    <?php echo ! empty( $ui_labels['page_title'] ) ? esc_html( $ui_labels['page_title'] ) : 'Кошик'; ?>
                </li>
            </ol>
        </nav>

        <h1 class="h2 fw-bold mb-4">
            <i class="bi bi-cart3"></i>
            <?php
            // Виводимо заголовок тільки якщо він заповнений
            if ( ! empty( $ui_labels['page_title'] ) ) {
                echo esc_html( $ui_labels['page_title'] );
            }
            ?>
            <span class="badge bg-primary ms-2" id="cartBadge"><?php echo awesometheme_get_cart_count(); ?></span>
        </h1>

        <?php if ( ! empty( $cart ) ) : ?>
            <div class="row">
                <div class="col-lg-8">
                    <div class="card shadow-sm">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0" id="cartTable">
                                <thead class="table-light">
                                <tr>
                                    <th>Товар</th>
                                    <th class="text-center">Ціна</th>
                                    <th class="text-center">Кількість</th>
                                    <th class="text-center">Сума</th>
                                    <th></th>
                                </tr>
                                </thead>
                                <tbody>
                                <?php foreach ( $cart as $product_id => $quantity ) : ?>
                                    <?php
                                    get_template_part( 'template-parts/cart-item', null, array(
                                            'product_id' => $product_id,
                                            'quantity'   => $quantity,
                                    ));
                                    ?>
                                <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="d-flex justify-content-between mt-3">
                        <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-outline-primary">
                            <i class="bi bi-arrow-left"></i>
                            <?php echo ! empty( $ui_labels['btn_continue'] ) ? esc_html( $ui_labels['btn_continue'] ) : ''; ?>
                        </a>
                        <button type="button" class="btn btn-outline-danger" id="clearCartBtn">
                            <i class="bi bi-trash"></i>
                            <?php echo ! empty( $ui_labels['btn_clear'] ) ? esc_html( $ui_labels['btn_clear'] ) : ''; ?>
                        </button>
                    </div>
                </div>

                <div class="col-lg-4">
                    <?php
                    $applied_promo = awesometheme_get_applied_promo();
                    $discount = awesometheme_get_promo_discount();
                    $final_total = awesometheme_get_cart_final_total();
                    ?>
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">
                                <i class="bi bi-receipt"></i>
                                <?php echo ! empty( $ui_labels['summary_title'] ) ? esc_html( $ui_labels['summary_title'] ) : ''; ?>
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Товари:</span>
                                <span id="cartItemsTotal"><?php echo number_format( $cart_total, 2 ); ?> ₴</span>
                            </div>

                            <div class="d-flex justify-content-between mb-2 <?php echo $applied_promo ? '' : 'd-none'; ?>" id="promoDiscountRow">
                                <span>Знижка (<span id="promoCodeDisplay"><?php echo $applied_promo ? esc_html( $applied_promo['code'] ) : ''; ?></span>):</span>
                                <span class="text-success" id="promoDiscountAmount">-<?php echo number_format( $discount, 2 ); ?> ₴</span>
                            </div>

                            <div class="d-flex justify-content-between mb-2">
                                <span>Доставка:</span>
                                <span class="text-success">Безкоштовно</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-3">
                                <span class="h5 fw-bold">Разом:</span>
                                <span class="h5 fw-bold text-primary" id="cartTotal"><?php echo number_format( $final_total, 2 ); ?> ₴</span>
                            </div>

                            <?php
                            $checkout_page = get_page_by_path( 'checkout' );
                            $checkout_url = $checkout_page ? get_permalink( $checkout_page ) : home_url( '/checkout/' );
                            ?>
                            <a href="<?php echo esc_url( $checkout_url ); ?>" class="btn btn-primary btn-lg w-100">
                                <i class="bi bi-credit-card"></i>
                                <?php echo ! empty( $ui_labels['btn_checkout'] ) ? esc_html( $ui_labels['btn_checkout'] ) : ''; ?>
                            </a>
                        </div>
                    </div>

                    <div class="card shadow-sm mt-3">
                        <div class="card-body">
                            <h6 class="mb-3">
                                <i class="bi bi-ticket-perforated"></i>
                                <?php echo ! empty( $ui_labels['promo_title'] ) ? esc_html( $ui_labels['promo_title'] ) : ''; ?>
                            </h6>

                            <?php if ( $applied_promo ) : ?>
                                <div id="appliedPromoSection">
                                    <div class="alert alert-success d-flex justify-content-between align-items-center mb-0">
                                        <div>
                                            <i class="bi bi-check-circle"></i>
                                            <strong><?php echo esc_html( $applied_promo['code'] ); ?></strong>
                                            <span class="text-muted">(-<?php echo esc_html( $applied_promo['discount_text'] ); ?>)</span>
                                        </div>
                                        <button type="button" class="btn btn-sm btn-outline-danger" id="removePromoBtn">
                                            <i class="bi bi-x"></i>
                                        </button>
                                    </div>
                                </div>
                            <?php else : ?>
                                <div id="promoInputSection">
                                    <div class="input-group">
                                        <input type="text" class="form-control" id="promoCodeInput"
                                               placeholder="<?php echo ! empty( $ui_labels['promo_placeholder'] ) ? esc_attr( $ui_labels['promo_placeholder'] ) : ''; ?>">
                                        <button class="btn btn-outline-primary" type="button" id="applyPromoBtn">
                                            <?php echo ! empty( $ui_labels['promo_btn_apply'] ) ? esc_html( $ui_labels['promo_btn_apply'] ) : ''; ?>
                                        </button>
                                    </div>
                                    <div class="invalid-feedback" id="promoError" style="display: none;"></div>
                                </div>

                                <div id="appliedPromoSection" class="d-none">
                                    <div class="alert alert-success d-flex justify-content-between align-items-center mb-0">
                                        <div>
                                            <i class="bi bi-check-circle"></i>
                                            <strong id="appliedPromoCode"></strong>
                                            <span class="text-muted" id="appliedPromoDiscount"></span>
                                        </div>
                                        <button type="button" class="btn btn-sm btn-outline-danger" id="removePromoBtn">
                                            <i class="bi bi-x"></i>
                                        </button>
                                    </div>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            </div>

        <?php else : ?>
            <div class="text-center py-5">
                <i class="bi bi-cart-x display-1 text-muted"></i>

                <?php if ( ! empty( $empty_section['title'] ) ) : ?>
                    <h3 class="mt-3"><?php echo esc_html( $empty_section['title'] ); ?></h3>
                <?php endif; ?>

                <?php if ( ! empty( $empty_section['text'] ) ) : ?>
                    <p class="text-muted">
                        <?php echo nl2br( esc_html( $empty_section['text'] ) ); ?>
                    </p>
                <?php endif; ?>

                <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-primary btn-lg">
                    <i class="bi bi-bag"></i>
                    <?php echo ! empty( $empty_section['btn_label'] ) ? esc_html( $empty_section['btn_label'] ) : ''; ?>
                </a>
            </div>
        <?php endif; ?>

    </div>

<?php get_footer(); ?>