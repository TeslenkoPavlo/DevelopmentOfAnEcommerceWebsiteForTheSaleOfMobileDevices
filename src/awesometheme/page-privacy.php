<?php
/**
 * Template Name: Політика конфіденційності
 */

get_header();

// === ОТРИМАННЯ ПОЛІВ ACF ===
$main_title   = get_field('privacy_main_title');
$update_label = get_field('privacy_update_label');

// Контакти
$cont_title   = get_field('privacy_contact_title');
$cont_intro   = get_field('privacy_contact_intro');
$email        = get_field('privacy_email');
$phone        = get_field('privacy_phone');
$address      = get_field('privacy_address');
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item active" aria-current="page">
                    <?php echo !empty($main_title) ? esc_html($main_title) : get_the_title(); ?>
                </li>
            </ol>
        </nav>

        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-5">

                        <?php if ( ! empty($main_title) ) : ?>
                            <h1 class="h2 fw-bold mb-4"><?php echo esc_html($main_title); ?></h1>
                        <?php endif; ?>

                        <?php if ( ! empty($update_label) ) : ?>
                            <p class="text-muted mb-4">
                                <?php echo esc_html($update_label); ?> <?php echo date( 'd.m.Y' ); ?>
                            </p>
                        <?php endif; ?>

                        <div class="privacy-content">

                            <?php if ( have_rows('privacy_sections') ) : ?>
                                <?php while ( have_rows('privacy_sections') ) : the_row();
                                    $sec_title = get_sub_field('sec_title');
                                    $sec_content = get_sub_field('sec_content');
                                    ?>
                                    <?php if ( ! empty($sec_title) || ! empty($sec_content) ) : ?>
                                        <section class="mb-5">
                                            <?php if ( ! empty($sec_title) ) : ?>
                                                <h4 class="fw-bold"><?php echo esc_html($sec_title); ?></h4>
                                            <?php endif; ?>

                                            <?php if ( ! empty($sec_content) ) : ?>
                                                <div><?php echo $sec_content; ?></div>
                                            <?php endif; ?>
                                        </section>
                                    <?php endif; ?>
                                <?php endwhile; ?>
                            <?php endif; ?>


                            <?php if ( ! empty($cont_title) || ! empty($cont_intro) || ! empty($email) || ! empty($phone) || ! empty($address) ) : ?>
                                <section>
                                    <?php if ( ! empty($cont_title) ) : ?>
                                        <h4 class="fw-bold"><?php echo esc_html($cont_title); ?></h4>
                                    <?php endif; ?>

                                    <?php if ( ! empty($cont_intro) ) : ?>
                                        <p><?php echo esc_html($cont_intro); ?></p>
                                    <?php endif; ?>

                                    <ul class="list-unstyled">

                                        <?php if ( ! empty($email) ) : ?>
                                            <li>
                                                <i class="bi bi-envelope"></i> Email:
                                                <a href="mailto:<?php echo esc_attr($email); ?>">
                                                    <?php echo esc_html($email); ?>
                                                </a>
                                            </li>
                                        <?php endif; ?>

                                        <?php if ( ! empty($phone) ) : ?>
                                            <li>
                                                <i class="bi bi-telephone"></i> Телефон:
                                                <a href="tel:<?php echo esc_attr( preg_replace('/[^0-9+]/', '', $phone) ); ?>">
                                                    <?php echo esc_html($phone); ?>
                                                </a>
                                            </li>
                                        <?php endif; ?>

                                        <?php if ( ! empty($address) ) : ?>
                                            <li>
                                                <i class="bi bi-geo-alt"></i> Адреса:
                                                <?php echo esc_html($address); ?>
                                            </li>
                                        <?php endif; ?>

                                    </ul>
                                </section>
                            <?php endif; ?>

                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>

<?php get_footer(); ?>