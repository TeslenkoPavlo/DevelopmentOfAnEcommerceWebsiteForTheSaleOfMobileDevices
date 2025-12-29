<?php
/**
 * Template Name: Про нас
 * Сторінка "Про нас"
 */

get_header();

// 1. Отримуємо значення полів для Hero секції
$hero_title = get_field('hero_title');
$hero_desc  = get_field('hero_desc');
$hero_img   = get_field('hero_image');
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item active" aria-current="page"><?php the_title(); ?></li>
            </ol>
        </nav>

        <div class="row align-items-center mb-5">
            <div class="col-lg-6 mb-4 mb-lg-0">
                <h1 class="display-5 fw-bold mb-4">
                    <?php echo $hero_title ? esc_html($hero_title) : get_the_title(); ?>
                </h1>

                <?php if( $hero_desc ): ?>
                    <div class="lead text-muted">
                        <?php echo nl2br(esc_html($hero_desc)); ?>
                    </div>
                <?php endif; ?>
            </div>

            <div class="col-lg-6">
                <?php if( !empty($hero_img) ): ?>
                    <img src="<?php echo esc_url($hero_img['url']); ?>"
                         alt="<?php echo esc_attr($hero_img['alt']); ?>"
                         class="img-fluid rounded shadow">
                <?php else: ?>
                    <div class="bg-light rounded shadow d-flex align-items-center justify-content-center" style="height: 400px;">
                        <span class="text-muted">Зображення не встановлено</span>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <?php if( have_rows('stats_list') ): ?>
            <div class="row text-center mb-5">
                <?php while( have_rows('stats_list') ): the_row();
                    $number = get_sub_field('stat_number');
                    $label = get_sub_field('stat_label');
                    ?>
                    <div class="col-6 col-md-3 mb-4">
                        <div class="card border-0 shadow-sm h-100">
                            <div class="card-body py-4">
                                <h2 class="display-4 fw-bold text-primary"><?php echo esc_html($number); ?></h2>
                                <p class="mb-0"><?php echo esc_html($label); ?></p>
                            </div>
                        </div>
                    </div>
                <?php endwhile; ?>
            </div>
        <?php endif; ?>

        <?php if( have_rows('values_list') ): ?>
            <div class="mb-5">
                <h2 class="text-center mb-4">Наші цінності</h2>
                <div class="row g-4">
                    <?php while( have_rows('values_list') ): the_row();
                        $icon = get_sub_field('val_icon'); // Наприклад: bi-shield-check
                        $title = get_sub_field('val_title');
                        $desc = get_sub_field('val_desc');
                        ?>
                        <div class="col-md-4">
                            <div class="card border-0 shadow-sm h-100 text-center">
                                <div class="card-body p-4">
                                    <div class="rounded-circle bg-primary text-white d-inline-flex align-items-center justify-content-center mb-3"
                                         style="width: 80px; height: 80px;">
                                        <i class="bi <?php echo esc_attr($icon); ?> fs-2"></i>
                                    </div>
                                    <h5 class="fw-bold"><?php echo esc_html($title); ?></h5>
                                    <p class="text-muted mb-0">
                                        <?php echo esc_html($desc); ?>
                                    </p>
                                </div>
                            </div>
                        </div>
                    <?php endwhile; ?>
                </div>
            </div>
        <?php endif; ?>

        <div class="bg-primary text-white rounded p-5 text-center">
            <h3 class="fw-bold mb-3">Маєте питання?</h3>
            <p class="mb-4">Наша команда завжди готова допомогти вам з вибором!</p>
            <?php
            $contacts_page = get_page_by_path( 'contacts' );
            $contacts_url = $contacts_page ? get_permalink( $contacts_page ) : home_url( '/contacts/' );
            ?>
            <a href="<?php echo esc_url( $contacts_url ); ?>" class="btn btn-light btn-lg">
                <i class="bi bi-envelope"></i> Зв'язатися з нами
            </a>
        </div>

    </div>

<?php get_footer(); ?>