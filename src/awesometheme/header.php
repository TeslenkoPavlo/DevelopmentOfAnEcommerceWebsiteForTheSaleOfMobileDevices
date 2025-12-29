<!doctype html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo( 'charset' ); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?php wp_title( '|', true, 'right' ); ?><?php bloginfo( 'name' ); ?></title>
    <?php wp_head(); ?>
    <script>
        // Запобігаємо алерту браузера про повторну відправку POST форми при оновленні сторінки
        if (window.history.replaceState) {
            window.history.replaceState(null, null, window.location.href);
        }
    </script>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<div class="page-loader">
    <div class="loader-spinner"></div>
</div>

<?php
// Отримуємо глобальні дані з ACF Options Page
$phone = get_field('phone_main', 'option');
$email = get_field('email_main', 'option');
$promo_text = get_field('header_promo_text', 'option');
?>

<div class="bg-dark text-white py-2 d-none d-md-block">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <small>
                    <?php if( $phone ): ?>
                        <a href="tel:<?php echo preg_replace('/[^0-9+]/', '', $phone); ?>" class="text-white text-decoration-none">
                            <i class="bi bi-telephone"></i> <?php echo esc_html($phone); ?>
                        </a>
                    <?php endif; ?>

                    <?php if( $phone && $email ): ?>
                        <span class="mx-2">|</span>
                    <?php endif; ?>

                    <?php if( $email ): ?>
                        <a href="mailto:<?php echo esc_attr($email); ?>" class="text-white text-decoration-none">
                            <i class="bi bi-envelope"></i> <?php echo esc_html($email); ?>
                        </a>
                    <?php endif; ?>
                </small>
            </div>

            <div class="col-md-6 text-end">
                <small>
                    <?php if( $promo_text ): ?>
                        <i class="bi bi-truck"></i> <?php echo esc_html($promo_text); ?>
                    <?php endif; ?>
                </small>
            </div>
        </div>
    </div>
</div>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold text-primary" href="<?php echo home_url(); ?>">
            <?php
            // Отримуємо назву бренду з ACF
            $brand_name = get_field('site_brand_name', 'option');
            // Якщо поле пусте, беремо системну назву сайту
            $site_title = $brand_name ? $brand_name : get_bloginfo( 'name' );
            ?>

            <?php if ( has_custom_logo() ) : ?>
                <?php the_custom_logo(); ?>
            <?php else : ?>
                <i class="bi bi-phone"></i> <?php echo esc_html( $site_title ); ?>
            <?php endif; ?>
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#mainNavbar" aria-controls="mainNavbar"
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link <?php echo is_front_page() ? 'active' : ''; ?>" href="<?php echo home_url(); ?>">
                        <i class="bi bi-house"></i> Головна
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?php echo is_post_type_archive( 'phone' ) ? 'active' : ''; ?>"
                       href="<?php echo get_post_type_archive_link( 'phone' ); ?>">
                        <i class="bi bi-grid"></i> Каталог
                    </a>
                </li>
                <?php
                $about_page = get_page_by_path( 'about' );
                if ( $about_page ) : ?>
                    <li class="nav-item">
                        <a class="nav-link <?php echo is_page( 'about' ) ? 'active' : ''; ?>" href="<?php echo get_permalink( $about_page ); ?>">
                            <i class="bi bi-info-circle"></i> Про нас
                        </a>
                    </li>
                <?php endif; ?>
                <?php
                $delivery_page = get_page_by_path( 'delivery' );
                if ( $delivery_page ) : ?>
                    <li class="nav-item">
                        <a class="nav-link <?php echo is_page( 'delivery' ) ? 'active' : ''; ?>" href="<?php echo get_permalink( $delivery_page ); ?>">
                            <i class="bi bi-truck"></i> Доставка
                        </a>
                    </li>
                <?php endif; ?>
                <?php
                $contacts_page = get_page_by_path( 'contacts' );
                if ( $contacts_page ) : ?>
                    <li class="nav-item">
                        <a class="nav-link <?php echo is_page( 'contacts' ) ? 'active' : ''; ?>" href="<?php echo get_permalink( $contacts_page ); ?>">
                            <i class="bi bi-envelope"></i> Контакти
                        </a>
                    </li>
                <?php endif; ?>
            </ul>

            <form class="d-flex me-3" role="search" method="GET" action="<?php echo get_post_type_archive_link( 'phone' ); ?>">
                <input type="hidden" name="post_type" value="phone">
                <div class="input-group">
                    <input class="form-control" type="search" name="s"
                           placeholder="Пошук телефонів..." aria-label="Search"
                           value="<?php echo isset( $_GET['s'] ) ? esc_attr( $_GET['s'] ) : ''; ?>">
                    <button class="btn btn-outline-primary" type="submit">
                        <i class="bi bi-search"></i>
                    </button>
                </div>
            </form>

            <div class="d-flex align-items-center gap-3">
                <?php if ( is_user_logged_in() ) :
                    $current_user = wp_get_current_user();
                    $my_account_page = get_page_by_path( 'my-account' );
                    $my_account_url = $my_account_page ? get_permalink( $my_account_page ) : home_url( '/my-account/' );
                    ?>
                    <div class="dropdown">
                        <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" role="button"
                           data-bs-toggle="dropdown" aria-expanded="false">
                            <?php echo get_avatar( $current_user->ID, 28, '', '', array( 'class' => 'rounded-circle me-1' ) ); ?>
                            <span class="d-none d-lg-inline"><?php echo esc_html( $current_user->display_name ); ?></span>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow-lg">
                            <li class="px-3 py-2 border-bottom">
                                <div class="d-flex align-items-center">
                                    <?php echo get_avatar( $current_user->ID, 40, '', '', array( 'class' => 'rounded-circle me-2' ) ); ?>
                                    <div>
                                        <strong class="d-block"><?php echo esc_html( $current_user->display_name ); ?></strong>
                                        <small class="text-muted"><?php echo esc_html( $current_user->user_email ); ?></small>
                                    </div>
                                </div>
                            </li>
                            <li><a class="dropdown-item py-2" href="<?php echo esc_url( $my_account_url ); ?>">
                                    <i class="bi bi-speedometer2 me-2"></i> Панель керування
                                </a></li>
                            <li><a class="dropdown-item py-2" href="<?php echo esc_url( add_query_arg( 'tab', 'profile', $my_account_url ) ); ?>">
                                    <i class="bi bi-person me-2"></i> Мій профіль
                                </a></li>
                            <li><a class="dropdown-item py-2" href="<?php echo esc_url( add_query_arg( 'tab', 'orders', $my_account_url ) ); ?>">
                                    <i class="bi bi-bag me-2"></i> Мої замовлення
                                </a></li>
                            <li><a class="dropdown-item py-2" href="<?php echo esc_url( add_query_arg( 'tab', 'wishlist', $my_account_url ) ); ?>">
                                    <i class="bi bi-heart me-2"></i> Список бажань
                                </a></li>
                            <li><a class="dropdown-item py-2" href="<?php echo esc_url( add_query_arg( 'tab', 'security', $my_account_url ) ); ?>">
                                    <i class="bi bi-shield-lock me-2"></i> Безпека
                                </a></li>
                            <?php if ( current_user_can( 'administrator' ) ) : ?>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item py-2" href="<?php echo esc_url( add_query_arg( 'tab', 'admin', $my_account_url ) ); ?>">
                                        <i class="bi bi-gear-fill me-2"></i> Адмін панель
                                    </a></li>
                            <?php endif; ?>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item py-2 text-danger" href="<?php echo wp_logout_url( home_url() ); ?>">
                                    <i class="bi bi-box-arrow-right me-2"></i> Вийти
                                </a></li>
                        </ul>
                    </div>
                <?php else :
                    $login_page = get_page_by_path( 'login' );
                    $login_url = $login_page ? get_permalink( $login_page ) : wp_login_url();
                    ?>
                    <div class="d-flex align-items-center gap-2">
                        <a class="btn btn-outline-primary btn-sm" href="<?php echo esc_url( $login_url ); ?>">
                            <i class="bi bi-box-arrow-in-right me-1"></i>
                            <span class="d-none d-md-inline">Вхід</span>
                        </a>
                        <a class="btn btn-primary btn-sm" href="<?php echo esc_url( $login_url . '#register' ); ?>">
                            <i class="bi bi-person-plus me-1"></i>
                            <span class="d-none d-md-inline">Реєстрація</span>
                        </a>
                    </div>
                <?php endif; ?>

                <?php
                $cart_page = get_page_by_path( 'cart' );
                $cart_url = $cart_page ? get_permalink( $cart_page ) : home_url( '/cart/' );
                $login_page_url = home_url( '/login/' );
                ?>
                <?php if ( is_user_logged_in() ) : ?>
                    <a class="nav-link position-relative" href="<?php echo esc_url( $cart_url ); ?>" id="cartLink">
                        <i class="bi bi-cart3 fs-5"></i>
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger cart-count"
                              id="headerCartCount">
                            <?php echo function_exists( 'awesometheme_get_cart_count' ) ? awesometheme_get_cart_count() : 0; ?>
                        </span>
                    </a>
                <?php else : ?>
                    <a class="nav-link position-relative text-muted" href="<?php echo esc_url( $login_page_url ); ?>" id="cartLink" title="Увійдіть, щоб використовувати кошик">
                        <i class="bi bi-cart3 fs-5"></i>
                    </a>
                <?php endif; ?>
            </div>
        </div>
    </div>
</nav>

<div class="toast-container position-fixed bottom-0 end-0 p-3">
    <div id="cartToast" class="toast" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="toast-header bg-success text-white">
            <i class="bi bi-check-circle me-2"></i>
            <strong class="me-auto">Mobile Store</strong>
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
        <div class="toast-body">
            Товар додано до кошика!
        </div>
    </div>
</div>