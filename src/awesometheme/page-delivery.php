<?php
/**
 * Template Name: Доставка та оплата
 * Сторінка інформації про доставку та оплату (ACF Version)
 */

get_header();

// Отримуємо основні заголовки сторінки
$page_title = get_field('delivery_title');
$page_subtitle = get_field('delivery_subtitle');
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item active" aria-current="page"><?php the_title(); ?></li>
            </ol>
        </nav>

        <h1 class="h2 fw-bold mb-4 text-center">
            <?php echo $page_title ? esc_html($page_title) : get_the_title(); ?>
        </h1>

        <?php if($page_subtitle): ?>
            <p class="text-center text-muted mb-5">
                <?php echo esc_html($page_subtitle); ?>
            </p>
        <?php endif; ?>

        <div class="row">
            <div class="col-lg-6 mb-4">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0"><i class="bi bi-truck"></i> Способи доставки</h4>
                    </div>
                    <div class="card-body">

                        <?php if( have_rows('delivery_methods') ): ?>
                            <?php while( have_rows('delivery_methods') ): the_row();
                                // Отримуємо підполя
                                $icon = get_sub_field('method_icon');
                                $name = get_sub_field('method_name');
                                $desc = get_sub_field('method_desc');
                                $details = get_sub_field('method_details'); // Text Area
                                ?>
                                <div class="d-flex mb-4">
                                    <div class="flex-shrink-0">
                                        <div class="rounded-circle bg-light d-flex align-items-center justify-content-center"
                                             style="width: 60px; height: 60px;">
                                            <i class="bi <?php echo esc_attr($icon); ?> text-primary fs-4"></i>
                                        </div>
                                    </div>
                                    <div class="ms-3">
                                        <h5 class="fw-bold"><?php echo esc_html($name); ?></h5>
                                        <p class="text-muted mb-1"><?php echo esc_html($desc); ?></p>

                                        <?php if($details): ?>
                                            <ul class="list-unstyled mb-0">
                                                <?php
                                                // Розбиваємо текст на рядки (кожен новий рядок в адмінці = новий пункт списку)
                                                $lines = explode("\n", $details);
                                                foreach($lines as $line):
                                                    if(trim($line)): // Перевіряємо, чи рядок не пустий
                                                        ?>
                                                        <li>
                                                            <i class="bi bi-check-circle text-success"></i>
                                                            <?php echo esc_html(trim($line)); ?>
                                                        </li>
                                                    <?php
                                                    endif;
                                                endforeach;
                                                ?>
                                            </ul>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <p class="text-muted">Інформація про доставку додається.</p>
                        <?php endif; ?>

                    </div>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-header bg-success text-white">
                        <h4 class="mb-0"><i class="bi bi-credit-card"></i> Способи оплати</h4>
                    </div>
                    <div class="card-body">

                        <?php if( have_rows('payment_methods') ): ?>
                            <?php while( have_rows('payment_methods') ): the_row();
                                $icon = get_sub_field('pay_icon');
                                $name = get_sub_field('pay_name');
                                $desc = get_sub_field('pay_desc');
                                $details = get_sub_field('pay_details');
                                ?>
                                <div class="d-flex mb-4">
                                    <div class="flex-shrink-0">
                                        <div class="rounded-circle bg-light d-flex align-items-center justify-content-center"
                                             style="width: 60px; height: 60px;">
                                            <i class="bi <?php echo esc_attr($icon); ?> text-success fs-4"></i>
                                        </div>
                                    </div>
                                    <div class="ms-3">
                                        <h5 class="fw-bold"><?php echo esc_html($name); ?></h5>
                                        <p class="text-muted mb-1"><?php echo esc_html($desc); ?></p>

                                        <?php if($details): ?>
                                            <ul class="list-unstyled mb-0">
                                                <?php
                                                $lines = explode("\n", $details);
                                                foreach($lines as $line):
                                                    if(trim($line)):
                                                        ?>
                                                        <li>
                                                            <i class="bi bi-check-circle text-success"></i>
                                                            <?php echo esc_html(trim($line)); ?>
                                                        </li>
                                                    <?php
                                                    endif;
                                                endforeach;
                                                ?>
                                            </ul>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <p class="text-muted">Інформація про оплату додається.</p>
                        <?php endif; ?>

                    </div>
                </div>
            </div>
        </div>

        <?php if( have_rows('faq_list') ): ?>
            <div class="row mt-4">
                <div class="col-12">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-4">
                            <h4 class="fw-bold mb-4"><i class="bi bi-question-circle text-primary"></i> Часті запитання</h4>

                            <div class="accordion" id="faqAccordion">
                                <?php
                                $i = 0; // Лічильник для створення унікальних ID (faq1, faq2...)
                                while( have_rows('faq_list') ): the_row();
                                    $i++;
                                    $q = get_sub_field('faq_question');
                                    $a = get_sub_field('faq_answer');

                                    // Перший елемент буде відкритим (show), інші закриті
                                    $show_class = ($i === 1) ? 'show' : '';
                                    $btn_collapsed = ($i === 1) ? '' : 'collapsed';
                                    ?>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button <?php echo $btn_collapsed; ?>" type="button" data-bs-toggle="collapse"
                                                    data-bs-target="#faq<?php echo $i; ?>">
                                                <?php echo esc_html($q); ?>
                                            </button>
                                        </h2>
                                        <div id="faq<?php echo $i; ?>" class="accordion-collapse collapse <?php echo $show_class; ?>" data-bs-parent="#faqAccordion">
                                            <div class="accordion-body">
                                                <?php echo nl2br(esc_html($a)); ?>
                                            </div>
                                        </div>
                                    </div>
                                <?php endwhile; ?>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        <?php endif; ?>

    </div>

<?php get_footer(); ?>