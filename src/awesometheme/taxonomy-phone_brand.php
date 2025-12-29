<?php
/**
 * Taxonomy Template: Phone Brand & Category
 * Сторінка для виводу товарів по брендам та категоріям
 */

get_header();

$term = get_queried_object();
$taxonomy = get_taxonomy( $term->taxonomy );
?>

<div class="container py-5">

    <!-- Breadcrumbs -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
            <li class="breadcrumb-item"><a href="<?php echo get_post_type_archive_link( 'phone' ); ?>">Каталог</a></li>
            <li class="breadcrumb-item active" aria-current="page"><?php echo esc_html( $term->name ); ?></li>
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
                <div>
                    <h1 class="h3 mb-1"><?php echo esc_html( $term->name ); ?></h1>
                    <?php if ( $term->description ) : ?>
                        <p class="text-muted mb-0"><?php echo esc_html( $term->description ); ?></p>
                    <?php endif; ?>
                </div>
                <span class="badge bg-primary fs-6">
                    <?php echo $term->count; ?> товарів
                </span>
            </div>

            <?php if ( have_posts() ) : ?>
                <div class="row">
                    <?php while ( have_posts() ) : the_post(); ?>
                        <?php get_template_part( 'template-parts/phone-card' ); ?>
                    <?php endwhile; ?>
                </div>

                <!-- Пагінація -->
                <nav class="mt-4">
                    <?php
                    echo paginate_links( array(
                        'prev_text' => '<i class="bi bi-chevron-left"></i>',
                        'next_text' => '<i class="bi bi-chevron-right"></i>',
                        'type'      => 'list',
                    ));
                    ?>
                </nav>

            <?php else : ?>
                <div class="alert alert-info">
                    <i class="bi bi-info-circle"></i> В цій категорії поки немає товарів.
                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>">Переглянути всі телефони</a>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php get_footer(); ?>
