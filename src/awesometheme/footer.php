<?php
// Отримуємо дані з ACF Options Page
$phone          = get_field('phone_main', 'option');
$email          = get_field('email_main', 'option');
$address        = get_field('address_text', 'option');
$work_schedule  = get_field('work_schedule', 'option');

// Отримуємо назву бренду (якщо пусте - беремо системну назву сайту)
$brand_field    = get_field('site_brand_name', 'option');
$site_name      = $brand_field ? $brand_field : get_bloginfo( 'name' );

// Соцмережі
$social_links = [
        ['url' => get_field('social_facebook', 'option'),  'icon' => 'bi-facebook',  'title' => 'Facebook'],
        ['url' => get_field('social_instagram', 'option'), 'icon' => 'bi-instagram', 'title' => 'Instagram'],
        ['url' => get_field('social_telegram', 'option'),  'icon' => 'bi-telegram',  'title' => 'Telegram'],
        ['url' => get_field('social_youtube', 'option'),   'icon' => 'bi-youtube',   'title' => 'YouTube'],
];
?>

<footer class="bg-dark text-white pt-5 pb-3 mt-5">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4">
                <h5 class="fw-bold mb-3 text-white">
                    <i class="bi bi-phone text-primary"></i> <?php echo esc_html( $site_name ); ?>
                </h5>
                <p class="text-muted">
                    <?php
                    echo get_bloginfo( 'description' ) ? get_bloginfo( 'description' ) : 'Ваш надійний партнер у світі мобільних технологій. Ми пропонуємо найкращі смартфони за найкращими цінами.';
                    ?>
                </p>
                <div class="d-flex gap-2">
                    <?php foreach ( $social_links as $social ) : ?>
                        <?php if ( ! empty( $social['url'] ) ) : ?>
                            <a href="<?php echo esc_url( $social['url'] ); ?>" target="_blank" class="btn btn-outline-light btn-sm" title="<?php echo esc_attr( $social['title'] ); ?>">
                                <i class="bi <?php echo esc_attr( $social['icon'] ); ?>"></i>
                            </a>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="fw-bold mb-3">Інформація</h6>
                <ul class="list-unstyled">
                    <?php
                    $footer_pages = array(
                            'about' => 'Про нас',
                            'delivery' => 'Доставка та оплата',
                            'privacy' => 'Політика конфіденційності',
                            'contacts' => 'Контакти',
                    );
                    foreach ( $footer_pages as $slug => $title ) :
                        $page = get_page_by_path( $slug );
                        if ( $page ) :
                            ?>
                            <li class="mb-2">
                                <a href="<?php echo get_permalink( $page ); ?>" class="text-muted text-decoration-none link-animated">
                                    <?php echo esc_html( $title ); ?>
                                </a>
                            </li>
                        <?php
                        endif;
                    endforeach;
                    ?>
                </ul>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="fw-bold mb-3">Категорії</h6>
                <ul class="list-unstyled">
                    <?php
                    $brands = get_terms( array(
                            'taxonomy'   => 'phone_brand',
                            'hide_empty' => true,
                            'number'     => 5,
                    ));
                    if ( ! empty( $brands ) && ! is_wp_error( $brands ) ) :
                        foreach ( $brands as $brand ) :
                            ?>
                            <li class="mb-2">
                                <a href="<?php echo get_term_link( $brand ); ?>" class="text-muted text-decoration-none">
                                    <?php echo esc_html( $brand->name ); ?>
                                </a>
                            </li>
                        <?php
                        endforeach;
                    endif;
                    ?>
                    <li class="mb-2">
                        <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="text-muted text-decoration-none">
                            Всі телефони →
                        </a>
                    </li>
                </ul>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <h6 class="fw-bold mb-3">Контакти</h6>
                <ul class="list-unstyled text-muted">
                    <?php if ( $address ) : ?>
                        <li class="mb-2">
                            <i class="bi bi-geo-alt text-primary"></i>
                            <?php echo esc_html( $address ); ?>
                        </li>
                    <?php endif; ?>

                    <?php if ( $phone ) : ?>
                        <li class="mb-2">
                            <i class="bi bi-telephone text-primary"></i>
                            <a href="tel:<?php echo preg_replace('/[^0-9+]/', '', $phone); ?>" class="text-muted text-decoration-none">
                                <?php echo esc_html( $phone ); ?>
                            </a>
                        </li>
                    <?php endif; ?>

                    <?php if ( $email ) : ?>
                        <li class="mb-2">
                            <i class="bi bi-envelope text-primary"></i>
                            <a href="mailto:<?php echo esc_attr( $email ); ?>" class="text-muted text-decoration-none">
                                <?php echo esc_html( $email ); ?>
                            </a>
                        </li>
                    <?php endif; ?>

                    <?php if ( $work_schedule ) : ?>
                        <li class="mb-2">
                            <i class="bi bi-clock text-primary"></i>
                            <?php echo esc_html( $work_schedule ); ?>
                        </li>
                    <?php endif; ?>
                </ul>
            </div>
        </div>

        <hr class="my-4">

        <div class="row align-items-center">
            <div class="col-md-6 text-center text-md-start">
                <p class="mb-0 text-muted">
                    © <?php echo date( 'Y' ); ?> <?php echo esc_html( $site_name ); ?>. Всі права захищені.
                </p>
            </div>
            <div class="col-md-6 text-center text-md-end">
                <img src="https://upload.wikimedia.org/wikipedia/commons/5/5e/Visa_Inc._logo.svg" alt="Visa" height="25" class="me-2">
                <img src="https://upload.wikimedia.org/wikipedia/commons/b/b7/MasterCard_Logo.svg" alt="MasterCard" height="25" class="me-2">
                <img src="https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg" alt="Apple Pay" height="25" class="me-2">
            </div>
        </div>
    </div>
</footer>

<button type="button" id="backToTop" aria-label="Повернутися вгору">
    <i class="bi bi-arrow-up"></i>
</button>

<div class="custom-modal-overlay" id="removeCartItemModal">
    <div class="custom-modal">
        <div class="custom-modal-icon">
            <i class="bi bi-trash3"></i>
        </div>
        <h4 class="custom-modal-title">Видалити товар?</h4>
        <p class="custom-modal-text">Ви впевнені, що хочете видалити цей товар з кошика?</p>
        <div class="custom-modal-buttons">
            <button type="button" class="btn btn-cancel" id="cancelRemoveItem">
                Скасувати
            </button>
            <button type="button" class="btn btn-confirm-delete" id="confirmRemoveItem">
                <i class="bi bi-trash"></i> Видалити
            </button>
        </div>
    </div>
</div>

<div class="custom-modal-overlay" id="clearCartModal">
    <div class="custom-modal">
        <div class="custom-modal-icon custom-modal-icon-warning">
            <i class="bi bi-cart-x"></i>
        </div>
        <h4 class="custom-modal-title">Очистити кошик?</h4>
        <p class="custom-modal-text">Ви впевнені, що хочете видалити всі товари з кошика? Цю дію неможливо скасувати.</p>
        <div class="custom-modal-buttons">
            <button type="button" class="btn btn-cancel" id="cancelClearCart">
                Скасувати
            </button>
            <button type="button" class="btn btn-confirm-delete" id="confirmClearCart">
                <i class="bi bi-trash"></i> Очистити
            </button>
        </div>
    </div>
</div>

<?php wp_footer(); ?>
</body>
</html>