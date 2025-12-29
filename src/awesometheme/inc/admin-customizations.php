<?php
/**
 * Admin Panel Customizations
 */

/**
 * Додати колонки в адмінці для телефонів
 */
function awesometheme_phone_columns( $columns ) {
    $new_columns = array();

    foreach ( $columns as $key => $value ) {
        $new_columns[ $key ] = $value;

        if ( $key === 'title' ) {
            $new_columns['phone_image'] = 'Фото';
            $new_columns['phone_price'] = 'Ціна';
            $new_columns['phone_stock'] = 'В наявності';
        }
    }

    return $new_columns;
}
add_filter( 'manage_phone_posts_columns', 'awesometheme_phone_columns' );

/**
 * Вміст колонок
 */
function awesometheme_phone_column_content( $column, $post_id ) {
    switch ( $column ) {
        case 'phone_image':
            if ( has_post_thumbnail( $post_id ) ) {
                echo get_the_post_thumbnail( $post_id, array( 50, 50 ) );
            } else {
                echo '—';
            }
            break;

        case 'phone_price':
            $price = get_field( 'price', $post_id );
            echo $price ? esc_html( $price ) . ' ₴' : '—';
            break;

        case 'phone_stock':
            $in_stock = get_field( 'in_stock', $post_id );
            if ( $in_stock ) {
                echo '<span style="color: green;">✓ Так</span>';
            } else {
                echo '<span style="color: red;">✗ Ні</span>';
            }
            break;
    }
}
add_action( 'manage_phone_posts_custom_column', 'awesometheme_phone_column_content', 10, 2 );

/**
 * Додати Dashboard Widget з статистикою
 */
function awesometheme_add_dashboard_widget() {
    wp_add_dashboard_widget(
        'awesometheme_stats_widget',
        'Статистика магазину',
        'awesometheme_dashboard_widget_content'
    );
}
add_action( 'wp_dashboard_setup', 'awesometheme_add_dashboard_widget' );

function awesometheme_dashboard_widget_content() {
    $phones_count = wp_count_posts( 'phone' );
    $published = $phones_count->publish;

    // Рахуємо товари в наявності
    $in_stock_query = new WP_Query( array(
        'post_type' => 'phone',
        'meta_query' => array(
            array(
                'key' => 'in_stock',
                'value' => '1',
                'compare' => '='
            )
        ),
        'posts_per_page' => -1,
    ));
    $in_stock = $in_stock_query->found_posts;

    echo '<div style="display: flex; gap: 20px;">';
    echo '<div style="text-align: center; padding: 15px; background: #f0f0f1; border-radius: 5px; flex: 1;">';
    echo '<div style="font-size: 32px; font-weight: bold; color: #2271b1;">' . $published . '</div>';
    echo '<div>Всього телефонів</div>';
    echo '</div>';
    echo '<div style="text-align: center; padding: 15px; background: #f0f0f1; border-radius: 5px; flex: 1;">';
    echo '<div style="font-size: 32px; font-weight: bold; color: #00a32a;">' . $in_stock . '</div>';
    echo '<div>В наявності</div>';
    echo '</div>';
    echo '</div>';

    echo '<p style="margin-top: 15px;"><a href="' . admin_url( 'edit.php?post_type=phone' ) . '" class="button button-primary">Керувати товарами</a></p>';
}

/**
 * Змінити текст в футері адмінки
 */
function awesometheme_admin_footer_text() {
    return 'Mobile Store by <strong>Awesome Theme</strong>';
}
add_filter( 'admin_footer_text', 'awesometheme_admin_footer_text' );

