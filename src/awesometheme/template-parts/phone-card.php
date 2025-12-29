<?php
/**
 * Template Part: Phone Card
 * Використовується для виводу картки товару в каталозі
 */

$price = get_field( 'price' );
$old_price = get_field( 'old_price' );
$brand = get_field( 'brand' );
$screen = get_field( 'screen_size' );
$in_stock = get_field( 'in_stock' );
$product_id = get_the_ID();
$is_in_wishlist = awesometheme_is_in_wishlist( $product_id );
$is_logged_in = is_user_logged_in();
$login_url = home_url( '/login/' );
?>

<div class="col-12 col-sm-6 col-lg-4 mb-4 phone-card">
    <div class="card h-100 shadow-sm border-0 position-relative">

        <!-- Wishlist Button -->
        <?php if ( $is_logged_in ) : ?>
            <button type="button"
                    class="btn btn-wishlist position-absolute top-0 start-0 m-2 <?php echo $is_in_wishlist ? 'active' : ''; ?>"
                    data-product-id="<?php echo $product_id; ?>"
                    title="<?php echo $is_in_wishlist ? 'Видалити зі списку бажань' : 'Додати до списку бажань'; ?>">
                <i class="bi <?php echo $is_in_wishlist ? 'bi-heart-fill' : 'bi-heart'; ?>"></i>
            </button>
        <?php else : ?>
            <a href="<?php echo esc_url( $login_url ); ?>"
               class="btn btn-wishlist position-absolute top-0 start-0 m-2 btn-login-required"
               title="Увійдіть, щоб додати до списку бажань">
                <i class="bi bi-heart"></i>
            </a>
        <?php endif; ?>

        <?php if ( $old_price && $old_price > $price ) : ?>
            <span class="badge bg-danger position-absolute top-0 end-0 m-2">Знижка!</span>
        <?php endif; ?>

        <?php if ( has_post_thumbnail() ) : ?>
            <a href="<?php the_permalink(); ?>" class="phone-card-img-wrapper">
                <img src="<?php the_post_thumbnail_url( 'phone-card' ); ?>"
                     alt="<?php the_title_attribute(); ?>">
            </a>
        <?php else : ?>
            <a href="<?php the_permalink(); ?>" class="phone-card-img-wrapper">
                <i class="bi bi-phone text-muted" style="font-size: 4rem;"></i>
            </a>
        <?php endif; ?>

        <div class="card-body d-flex flex-column">
            <h5 class="card-title fw-bold">
                <a href="<?php the_permalink(); ?>" class="text-decoration-none text-dark">
                    <?php the_title(); ?>
                </a>
            </h5>

            <?php if ( $brand ) : ?>
                <p class="text-muted small mb-2">
                    <i class="bi bi-tag"></i> <?php echo esc_html( $brand ); ?>
                </p>
            <?php endif; ?>

            <?php if ( $screen ) : ?>
                <p class="text-muted small mb-2">
                    <i class="bi bi-display"></i> <?php echo esc_html( $screen ); ?>
                </p>
            <?php endif; ?>

            <div class="mt-auto">
                <?php if ( $price ) : ?>
                    <div class="mb-3">
                        <?php if ( $old_price && $old_price > $price ) : ?>
                            <span class="text-muted text-decoration-line-through small"><?php echo esc_html( $old_price ); ?> ₴</span>
                        <?php endif; ?>
                        <span class="h4 text-primary fw-bold"><?php echo esc_html( $price ); ?> ₴</span>
                    </div>
                <?php endif; ?>

                <?php if ( $in_stock ) : ?>
                    <span class="badge bg-success mb-2"><i class="bi bi-check-circle"></i> В наявності</span>
                <?php else : ?>
                    <span class="badge bg-secondary mb-2"><i class="bi bi-x-circle"></i> Немає в наявності</span>
                <?php endif; ?>

                <div class="d-flex gap-2">
                    <a href="<?php the_permalink(); ?>" class="btn btn-outline-primary flex-grow-1">
                        <i class="bi bi-eye"></i> Детальніше
                    </a>
                    <?php if ( $is_logged_in ) : ?>
                        <?php if ( $in_stock ) : ?>
                            <button type="button"
                                    class="btn btn-primary add-to-cart-btn"
                                    data-product-id="<?php echo get_the_ID(); ?>"
                                    title="Додати">
                                <i class="bi bi-cart-plus"></i>
                            </button>
                        <?php else : ?>
                            <button type="button"
                                    class="btn btn-secondary"
                                    disabled
                                    title="Немає в наявності">
                                <i class="bi bi-cart-plus"></i>
                            </button>
                        <?php endif; ?>
                    <?php else : ?>
                        <a href="<?php echo esc_url( $login_url ); ?>"
                           class="btn btn-primary btn-login-required"
                           title="Увійдіть, щоб додати">
                            <i class="bi bi-cart-plus"></i>
                        </a>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</div>
