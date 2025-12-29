<?php
/**
 * Theme Setup & Configuration
 */

function awesometheme_setup() {
    // Підтримка мініатюр
    add_theme_support( 'post-thumbnails' );

    // Підтримка title tag
    add_theme_support( 'title-tag' );

    // Підтримка HTML5
    add_theme_support( 'html5', array(
        'search-form',
        'comment-form',
        'comment-list',
        'gallery',
        'caption',
    ));

    // Підтримка кастомного логотипу
    add_theme_support( 'custom-logo', array(
        'height'      => 60,
        'width'       => 200,
        'flex-height' => true,
        'flex-width'  => true,
    ));

    // Розміри зображень
    add_image_size( 'phone-card', 300, 300, true );
    add_image_size( 'phone-single', 600, 600, false );
}
add_action( 'after_setup_theme', 'awesometheme_setup' );

/**
 * Підключення скриптів та стилів
 */
function awesometheme_scripts() {
    // Google Fonts - Montserrat & Open Sans
    wp_enqueue_style( 'google-fonts', 'https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700;800&family=Open+Sans:wght@300;400;500;600;700&display=swap', array(), null );

    // Bootstrap CSS
    wp_enqueue_style( 'bootstrap-css', 'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css', array(), '5.3.0' );

    // Bootstrap Icons
    wp_enqueue_style( 'bootstrap-icons', 'https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css', array(), '1.11.0' );

    // Custom styles
    wp_enqueue_style( 'awesometheme-custom', get_template_directory_uri() . '/assets/css/custom.css', array( 'bootstrap-css', 'google-fonts' ), '2.3.1' );

    // Main style.css
    wp_enqueue_style( 'awesometheme-style', get_stylesheet_uri(), array( 'awesometheme-custom' ), '2.3.1' );

    // Bootstrap JS
    wp_enqueue_script( 'bootstrap-js', 'https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js', array(), '5.3.0', true );

    // Custom JS
    wp_enqueue_script( 'awesometheme-main', get_template_directory_uri() . '/assets/js/main.js', array( 'jquery', 'bootstrap-js' ), '2.3.1', true );

    // Локалізація для AJAX
    wp_localize_script( 'awesometheme-main', 'awesometheme_ajax', array(
        'ajax_url' => admin_url( 'admin-ajax.php' ),
        'nonce'    => wp_create_nonce( 'awesometheme_cart_nonce' ),
        'home_url' => home_url( '/' ),
    ));
}
add_action( 'wp_enqueue_scripts', 'awesometheme_scripts' );

/**
 * Sidebars/Widgets
 */
function awesometheme_widgets_init() {
    register_sidebar( array(
        'name'          => 'Сайдбар магазину',
        'id'            => 'shop-sidebar',
        'description'   => 'Віджети для сторінки магазину',
        'before_widget' => '<div class="widget mb-4 %2$s">',
        'after_widget'  => '</div>',
        'before_title'  => '<h5 class="widget-title fw-bold mb-3">',
        'after_title'   => '</h5>',
    ));

    register_sidebar( array(
        'name'          => 'Футер колонка 1',
        'id'            => 'footer-1',
        'description'   => 'Перша колонка футера',
        'before_widget' => '<div class="widget %2$s">',
        'after_widget'  => '</div>',
        'before_title'  => '<h6 class="widget-title fw-bold mb-3">',
        'after_title'   => '</h6>',
    ));

    register_sidebar( array(
        'name'          => 'Футер колонка 2',
        'id'            => 'footer-2',
        'description'   => 'Друга колонка футера',
        'before_widget' => '<div class="widget %2$s">',
        'after_widget'  => '</div>',
        'before_title'  => '<h6 class="widget-title fw-bold mb-3">',
        'after_title'   => '</h6>',
    ));

    register_sidebar( array(
        'name'          => 'Футер колонка 3',
        'id'            => 'footer-3',
        'description'   => 'Третя колонка футера',
        'before_widget' => '<div class="widget %2$s">',
        'after_widget'  => '</div>',
        'before_title'  => '<h6 class="widget-title fw-bold mb-3">',
        'after_title'   => '</h6>',
    ));
}
add_action( 'widgets_init', 'awesometheme_widgets_init' );

/**
 * Створення необхідних сторінок при активації теми
 */
function awesometheme_create_pages() {
    $pages = array(
        'about' => array(
            'title'    => 'Про нас',
            'template' => 'page-about.php',
        ),
        'delivery' => array(
            'title'    => 'Доставка',
            'template' => 'page-delivery.php',
        ),
        'contacts' => array(
            'title'    => 'Контакти',
            'template' => 'page-contacts.php',
        ),
        'cart' => array(
            'title'    => 'Кошик',
            'template' => 'page-cart.php',
        ),
        'checkout' => array(
            'title'    => 'Оформлення замовлення',
            'template' => 'page-checkout.php',
        ),
        'payment' => array(
            'title'    => 'Оплата',
            'template' => 'page-payment.php',
        ),
        'payment-result' => array(
            'title'    => 'Результат оплати',
            'template' => 'page-payment-result.php',
        ),
        'login' => array(
            'title'    => 'Вхід',
            'template' => 'page-login.php',
        ),
        'my-account' => array(
            'title'    => 'Особистий кабінет',
            'template' => 'page-my-account.php',
        ),
        'privacy' => array(
            'title'    => 'Політика конфіденційності',
            'template' => 'page-privacy.php',
        ),
    );

    foreach ( $pages as $slug => $page_data ) {
        // Перевіряємо чи сторінка вже існує
        $existing_page = get_page_by_path( $slug );

        if ( ! $existing_page ) {
            $page_id = wp_insert_post( array(
                'post_title'     => $page_data['title'],
                'post_name'      => $slug,
                'post_status'    => 'publish',
                'post_type'      => 'page',
                'post_content'   => '',
                'comment_status' => 'closed',
            ) );

            if ( $page_id && ! is_wp_error( $page_id ) ) {
                update_post_meta( $page_id, '_wp_page_template', $page_data['template'] );
            }
        }
    }
}
add_action( 'after_switch_theme', 'awesometheme_create_pages' );

/**
 * Також створюємо сторінки при завантаженні адмін-панелі (якщо вони не існують)
 */
function awesometheme_maybe_create_pages() {
    // Перевіряємо наявність обов'язкових сторінок
    $required_pages = array( 'about', 'contacts', 'delivery', 'cart', 'checkout', 'payment', 'payment-result', 'login', 'my-account', 'privacy' );
    $pages_missing = false;

    foreach ( $required_pages as $slug ) {
        if ( ! get_page_by_path( $slug ) ) {
            $pages_missing = true;
            break;
        }
    }

    // Якщо якась сторінка відсутня - створюємо всі
    if ( $pages_missing ) {
        awesometheme_create_pages();
        // Оновлюємо permalinks
        flush_rewrite_rules();
    }
}
add_action( 'admin_init', 'awesometheme_maybe_create_pages' );

/**
 * Створюємо сторінки при першому відвідуванні сайту
 */
function awesometheme_create_pages_on_frontend() {
    if ( is_admin() ) {
        return;
    }

    // Перевіряємо наявність всіх обов'язкових сторінок
    $required_pages = array( 'about', 'contacts', 'delivery', 'privacy', 'cart', 'checkout', 'payment', 'payment-result', 'login', 'my-account' );
    $pages_missing = false;

    foreach ( $required_pages as $slug ) {
        if ( ! get_page_by_path( $slug ) ) {
            $pages_missing = true;
            break;
        }
    }

    // Якщо якась сторінка відсутня - створюємо всі
    if ( $pages_missing ) {
        awesometheme_create_pages();
        flush_rewrite_rules();
    }
}
add_action( 'wp', 'awesometheme_create_pages_on_frontend' );
