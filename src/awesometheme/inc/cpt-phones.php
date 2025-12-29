<?php
/**
 * Custom Post Type: Phone
 */

function awesometheme_register_phone_cpt() {
    $labels = array(
        'name'               => 'Телефони',
        'singular_name'      => 'Телефон',
        'menu_name'          => 'Phones',
        'add_new'            => 'Додати новий',
        'add_new_item'       => 'Додати новий телефон',
        'edit_item'          => 'Редагувати телефон',
        'new_item'           => 'Новий телефон',
        'view_item'          => 'Переглянути телефон',
        'search_items'       => 'Шукати телефони',
        'not_found'          => 'Телефонів не знайдено',
        'not_found_in_trash' => 'В кошику телефонів немає',
    );

    $args = array(
        'labels'             => $labels,
        'public'             => true,
        'publicly_queryable' => true,
        'show_ui'            => true,
        'show_in_menu'       => true,
        'query_var'          => true,
        'rewrite'            => array( 'slug' => 'phone', 'with_front' => false ),
        'capability_type'    => 'post',
        'has_archive'        => 'phones',
        'hierarchical'       => false,
        'menu_position'      => 5,
        'menu_icon'          => 'dashicons-smartphone',
        'supports'           => array( 'title', 'editor', 'thumbnail', 'excerpt' ),
    );

    register_post_type( 'phone', $args );
}
add_action( 'init', 'awesometheme_register_phone_cpt' );

/**
 * Оновлення правил перезапису при активації теми
 */
function awesometheme_rewrite_flush() {
    awesometheme_register_phone_cpt();
    awesometheme_register_phone_taxonomies();
    flush_rewrite_rules();
}
add_action( 'after_switch_theme', 'awesometheme_rewrite_flush' );

/**
 * Реєстрація таксономії для брендів
 */
function awesometheme_register_phone_taxonomies() {
    // Таксономія Brand
    register_taxonomy( 'phone_brand', 'phone', array(
        'labels' => array(
            'name'          => 'Бренди',
            'singular_name' => 'Бренд',
            'search_items'  => 'Шукати бренди',
            'all_items'     => 'Всі бренди',
            'edit_item'     => 'Редагувати бренд',
            'add_new_item'  => 'Додати бренд',
        ),
        'hierarchical'      => true,
        'show_ui'           => true,
        'show_in_menu'      => false,
        'show_admin_column' => true,
        'rewrite'           => array( 'slug' => 'brand' ),
    ));

    // Таксономія Category
    register_taxonomy( 'phone_category', 'phone', array(
        'labels' => array(
            'name'          => 'Категорії телефонів',
            'singular_name' => 'Категорія',
            'search_items'  => 'Шукати категорії',
            'all_items'     => 'Всі категорії',
            'edit_item'     => 'Редагувати категорію',
            'add_new_item'  => 'Додати категорію',
        ),
        'hierarchical'      => true,
        'show_ui'           => true,
        'show_in_menu'      => false,
        'show_admin_column' => true,
        'rewrite'           => array( 'slug' => 'phone-category' ),
    ));
}
add_action( 'init', 'awesometheme_register_phone_taxonomies' );

/**
 * Перенаправлення пошуку телефонів на архів телефонів
 * Спрацьовує тільки на стандартній сторінці пошуку WordPress /?s=
 */
function awesometheme_phone_search_redirect() {
    // Перевіряємо чи це стандартна сторінка пошуку WordPress (не архів телефонів)
    if ( is_search() && ! is_post_type_archive( 'phone' ) && isset( $_GET['post_type'] ) && $_GET['post_type'] === 'phone' ) {
        $search_query = isset( $_GET['s'] ) ? urlencode( $_GET['s'] ) : '';
        $redirect_url = get_post_type_archive_link( 'phone' );
        if ( ! empty( $search_query ) ) {
            $redirect_url = add_query_arg( 's', $_GET['s'], $redirect_url );
        }
        wp_safe_redirect( $redirect_url );
        exit;
    }
}
add_action( 'template_redirect', 'awesometheme_phone_search_redirect' );

/**
 * Модифікуємо головний запит для пошуку телефонів на архівній сторінці
 */
function awesometheme_modify_phone_archive_query( $query ) {
    if ( ! is_admin() && $query->is_main_query() && is_post_type_archive( 'phone' ) ) {
        // Якщо є пошуковий запит в URL
        if ( isset( $_GET['s'] ) && ! empty( $_GET['s'] ) ) {
            $query->set( 's', sanitize_text_field( $_GET['s'] ) );
        }
    }
}
add_action( 'pre_get_posts', 'awesometheme_modify_phone_archive_query' );

