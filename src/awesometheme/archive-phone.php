<?php
/**
 * Archive Template: Phone
 * Сторінка каталогу телефонів (категорії)
 */

get_header();

// Обробка фільтрів
$args = array(
    'post_type'      => 'phone',
    'posts_per_page' => 12,
    'paged'          => get_query_var( 'paged' ) ? get_query_var( 'paged' ) : 1,
);

// Пошук по назві
if ( isset( $_GET['s'] ) && ! empty( $_GET['s'] ) ) {
    $args['s'] = sanitize_text_field( $_GET['s'] );
}

// Фільтр по категорії
if ( isset( $_GET['phone_category'] ) && ! empty( $_GET['phone_category'] ) ) {
    $args['tax_query'][] = array(
        'taxonomy' => 'phone_category',
        'field'    => 'slug',
        'terms'    => sanitize_text_field( $_GET['phone_category'] ),
    );
}

// Фільтр по ціні та бренду
$meta_query = array();

// Фільтр по бренду (ACF поле)
if ( isset( $_GET['brand'] ) && ! empty( $_GET['brand'] ) ) {
    $meta_query[] = array(
        'key'     => 'brand',
        'value'   => sanitize_text_field( $_GET['brand'] ),
        'compare' => '=',
    );
}

if ( isset( $_GET['min_price'] ) && ! empty( $_GET['min_price'] ) ) {
    $meta_query[] = array(
        'key'     => 'price',
        'value'   => intval( $_GET['min_price'] ),
        'compare' => '>=',
        'type'    => 'NUMERIC',
    );
}
if ( isset( $_GET['max_price'] ) && ! empty( $_GET['max_price'] ) ) {
    $meta_query[] = array(
        'key'     => 'price',
        'value'   => intval( $_GET['max_price'] ),
        'compare' => '<=',
        'type'    => 'NUMERIC',
    );
}
if ( ! empty( $meta_query ) ) {
    $args['meta_query'] = $meta_query;
}

// Сортування
if ( isset( $_GET['sort'] ) && ! empty( $_GET['sort'] ) ) {
    switch ( $_GET['sort'] ) {
        case 'price_asc':
            $args['meta_key'] = 'price';
            $args['orderby']  = 'meta_value_num';
            $args['order']    = 'ASC';
            break;
        case 'price_desc':
            $args['meta_key'] = 'price';
            $args['orderby']  = 'meta_value_num';
            $args['order']    = 'DESC';
            break;
        case 'name_asc':
            $args['orderby'] = 'title';
            $args['order']   = 'ASC';
            break;
        case 'name_desc':
            $args['orderby'] = 'title';
            $args['order']   = 'DESC';
            break;
    }
}

$phones_query = new WP_Query( $args );
?>

<div class="container py-5">

    <!-- Breadcrumbs -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
            <li class="breadcrumb-item active" aria-current="page">Каталог</li>
        </ol>
    </nav>

    <div class="row">
        <!-- Sidebar з фільтрами -->
        <div class="col-lg-3 mb-4">
            <?php get_template_part( 'template-parts/phone-filters' ); ?>
        </div>

        <!-- Каталог товарів -->
        <div class="col-lg-9">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1 class="h3 mb-0">
                    <?php
                    if ( isset( $_GET['s'] ) && ! empty( $_GET['s'] ) ) {
                        echo 'Результати пошуку: "' . esc_html( $_GET['s'] ) . '"';
                    } elseif ( is_tax( 'phone_brand' ) ) {
                        single_term_title( 'Бренд: ' );
                    } elseif ( is_tax( 'phone_category' ) ) {
                        single_term_title( 'Категорія: ' );
                    } else {
                        echo 'Каталог телефонів';
                    }
                    ?>
                </h1>
                <span class="text-muted">
                    Знайдено: <?php echo $phones_query->found_posts; ?> товарів
                </span>
            </div>

            <?php if ( $phones_query->have_posts() ) : ?>
                <div class="row">
                    <?php while ( $phones_query->have_posts() ) : $phones_query->the_post(); ?>
                        <?php get_template_part( 'template-parts/phone-card' ); ?>
                    <?php endwhile; ?>
                </div>

                <!-- Пагінація -->
                <nav class="mt-4">
                    <?php
                    echo paginate_links( array(
                        'total'     => $phones_query->max_num_pages,
                        'current'   => max( 1, get_query_var( 'paged' ) ),
                        'prev_text' => '<i class="bi bi-chevron-left"></i>',
                        'next_text' => '<i class="bi bi-chevron-right"></i>',
                        'type'      => 'list',
                        'before_page_number' => '',
                    ));
                    ?>
                </nav>

                <?php wp_reset_postdata(); ?>
            <?php else : ?>
                <div class="alert alert-info">
                    <i class="bi bi-info-circle"></i> Товарів за вашим запитом не знайдено.
                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>">Скинути фільтри</a>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php get_footer(); ?>
