<?php
/**
 * Home Page Template
 * Головна сторінка магазину (ACF Version)
 */

get_header();

// --- 1. Отримуємо дані для HERO секції ---
$hero_title = get_field('home_hero_title');
$hero_desc  = get_field('home_hero_desc');
$hero_img   = get_field('home_hero_image'); // Поле типу Image (Array)

// --- 2. Отримуємо заголовок для НОВИНОК ---
$latest_title = get_field('home_latest_title');

// --- 3. Отримуємо дані для ПІДПИСКИ ---
$news_title = get_field('newsletter_title');
$news_desc  = get_field('newsletter_desc');
?>

    <section class="bg-primary text-white py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <h1 class="display-4 fw-bold mb-4">
                        <?php echo esc_html($hero_title); ?>
                    </h1>

                    <?php if($hero_desc): ?>
                        <p class="lead mb-4">
                            <?php echo nl2br(esc_html($hero_desc)); ?>
                        </p>
                    <?php endif; ?>

                    <div class="d-flex gap-3 flex-wrap">
                        <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-light btn-lg">
                            <i class="bi bi-grid"></i> Каталог
                        </a>
                        <?php
                        $about_page = get_page_by_path( 'about' );
                        $about_url = $about_page ? get_permalink( $about_page ) : home_url( '/about/' );
                        ?>
                        <a href="<?php echo esc_url( $about_url ); ?>" class="btn btn-outline-light btn-lg">
                            Про нас
                        </a>
                    </div>
                </div>

                <div class="col-lg-6 text-center">
                    <?php if( !empty($hero_img) ): ?>
                        <img src="<?php echo esc_url($hero_img['url']); ?>"
                             alt="<?php echo esc_attr($hero_img['alt']); ?>"
                             class="img-fluid rounded shadow-lg"
                             style="max-height: 400px; object-fit: cover;">
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </section>

<?php if( have_rows('home_features') ): ?>
    <section class="py-5 bg-light">
        <div class="container">
            <div class="row text-center g-4">
                <?php while( have_rows('home_features') ): the_row();
                    $f_icon = get_sub_field('feature_icon');
                    $f_title = get_sub_field('feature_title');
                    $f_subtitle = get_sub_field('feature_subtitle');
                    ?>
                    <div class="col-6 col-md-3">
                        <div class="p-3">
                            <i class="bi <?php echo esc_attr($f_icon); ?> text-primary display-5 mb-3"></i>
                            <h6 class="fw-bold"><?php echo esc_html($f_title); ?></h6>
                            <small class="text-muted"><?php echo esc_html($f_subtitle); ?></small>
                        </div>
                    </div>
                <?php endwhile; ?>
            </div>
        </div>
    </section>
<?php endif; ?>

    <section class="py-5">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold mb-0">
                    <i class="bi bi-stars text-warning"></i>
                    <?php echo $latest_title ? esc_html($latest_title) : 'Новинки'; ?>
                </h2>
                <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-outline-primary">
                    Всі товари <i class="bi bi-arrow-right"></i>
                </a>
            </div>

            <div class="row">
                <?php
                $latest_phones = new WP_Query( array(
                        'post_type'      => 'phone',
                        'posts_per_page' => 8,
                        'orderby'        => 'date',
                        'order'          => 'DESC',
                ));

                if ( $latest_phones->have_posts() ) :
                    while ( $latest_phones->have_posts() ) : $latest_phones->the_post();
                        get_template_part( 'template-parts/phone-card' );
                    endwhile;
                    wp_reset_postdata();
                else :
                    ?>
                    <div class="col-12">
                        <div class="alert alert-info text-center">
                            <i class="bi bi-info-circle"></i>
                            Товарів поки немає. Зайди в адмінку і додай телефони в меню "Phones"!
                        </div>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </section>

<?php
$brands = get_terms( array(
        'taxonomy'   => 'phone_brand',
        'hide_empty' => false,
        'number'     => 6,
));

if ( ! empty( $brands ) && ! is_wp_error( $brands ) ) :
    ?>
    <section class="py-5 bg-light">
        <div class="container">
            <h2 class="fw-bold text-center mb-4">
                <i class="bi bi-collection"></i> Популярні бренди
            </h2>

            <div class="row g-4 justify-content-center">
                <?php foreach ( $brands as $brand ) : ?>
                    <div class="col-6 col-md-4 col-lg-2">
                        <a href="<?php echo get_term_link( $brand ); ?>"
                           class="card border-0 shadow-sm h-100 text-decoration-none text-center py-4 px-3 brand-card">
                            <div class="card-body">
                                <i class="bi bi-phone display-5 text-primary mb-2"></i>
                                <h6 class="fw-bold mb-0"><?php echo esc_html( $brand->name ); ?></h6>
                                <small class="text-muted"><?php echo $brand->count; ?> товарів</small>
                            </div>
                        </a>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </section>
<?php endif; ?>

<?php
$sale_phones = new WP_Query( array(
        'post_type'      => 'phone',
        'posts_per_page' => 4,
        'meta_query'     => array(
                'relation' => 'AND',
                array(
                        'key'     => 'old_price',
                        'value'   => '',
                        'compare' => '!=',
                ),
                array(
                        'key'     => 'old_price',
                        'value'   => '0',
                        'compare' => '>',
                        'type'    => 'NUMERIC',
                ),
        ),
));

if ( $sale_phones->have_posts() ) :
    ?>
    <section class="py-5">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold mb-0">
                    <i class="bi bi-percent text-danger"></i> Акції та знижки
                </h2>
                <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>?sale=1" class="btn btn-outline-danger">
                    Всі акції <i class="bi bi-arrow-right"></i>
                </a>
            </div>

            <div class="row">
                <?php
                while ( $sale_phones->have_posts() ) : $sale_phones->the_post();
                    get_template_part( 'template-parts/phone-card' );
                endwhile;
                wp_reset_postdata();
                ?>
            </div>
        </div>
    </section>
<?php endif; ?>

<?php if( have_rows('home_why_us') ): ?>
    <section class="py-5 bg-primary text-white">
        <div class="container">
            <h2 class="fw-bold text-center mb-5">Чому обирають нас?</h2>

            <div class="row g-4">
                <?php while( have_rows('home_why_us') ): the_row();
                    $w_icon = get_sub_field('why_icon');
                    $w_title = get_sub_field('why_title');
                    $w_desc = get_sub_field('why_desc');
                    ?>
                    <div class="col-md-4">
                        <div class="text-center">
                            <div class="rounded-circle bg-white text-primary d-inline-flex align-items-center justify-content-center mb-3"
                                 style="width: 80px; height: 80px;">
                                <i class="bi <?php echo esc_attr($w_icon); ?> fs-2"></i>
                            </div>
                            <h5 class="fw-bold"><?php echo esc_html($w_title); ?></h5>
                            <p class="text-white-50">
                                <?php echo esc_html($w_desc); ?>
                            </p>
                        </div>
                    </div>
                <?php endwhile; ?>
            </div>
        </div>
    </section>
<?php endif; ?>

    <section class="py-5">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-6 text-center">
                    <h3 class="fw-bold mb-3">
                        <?php echo esc_html($news_title); ?>
                    </h3>
                    <?php if($news_desc): ?>
                        <p class="text-muted mb-4">
                            <?php echo nl2br(esc_html($news_desc)); ?>
                        </p>
                    <?php endif; ?>

                    <form class="d-flex gap-2 justify-content-center flex-wrap" id="newsletterForm">
                        <div class="position-relative">
                            <input type="email" class="form-control" style="min-width: 300px;"
                                   placeholder="example@gmail.com" required id="newsletterEmail">
                            <div class="invalid-feedback text-start">Email повинен закінчуватися на @gmail.com</div>
                        </div>
                        <button type="submit" class="btn btn-primary" id="newsletterBtn">
                            <i class="bi bi-envelope"></i> Підписатися
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <script>
        (function() {
            var form = document.getElementById('newsletterForm');
            var emailInput = document.getElementById('newsletterEmail');
            var btn = document.getElementById('newsletterBtn');

            // Функція перевірки email
            function isValidEmail(email) {
                var gmailRegex = /^[a-zA-Z0-9._%+-]+@gmail\.com$/i;
                return gmailRegex.test(email);
            }

            if (emailInput) {
                emailInput.addEventListener('input', function() {
                    if (this.value.length > 0) {
                        if (isValidEmail(this.value)) {
                            this.classList.remove('is-invalid');
                            this.classList.add('is-valid');
                        } else {
                            this.classList.remove('is-valid');
                            this.classList.add('is-invalid');
                        }
                    } else {
                        this.classList.remove('is-valid', 'is-invalid');
                    }
                });

                emailInput.addEventListener('blur', function() {
                    if (this.value && !isValidEmail(this.value)) {
                        this.classList.add('is-invalid');
                    }
                });
            }

            if (form) {
                form.addEventListener('submit', function(e) {
                    e.preventDefault();
                    var email = emailInput.value;

                    if (!isValidEmail(email)) {
                        emailInput.classList.add('is-invalid');
                        emailInput.focus();
                        return;
                    }

                    // Успішна підписка
                    btn.innerHTML = '<i class="bi bi-check-lg"></i> Підписано!';
                    btn.classList.remove('btn-primary');
                    btn.classList.add('btn-success');

                    btn.disabled = true;
                    emailInput.value = '';
                    emailInput.disabled = true;
                    emailInput.classList.remove('is-valid', 'is-invalid');
                });
            }
        })();
    </script>

<?php get_footer(); ?>