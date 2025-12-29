<?php
/**
 * Single Template: Phone
 * Сторінка окремого товару
 */

get_header();

while ( have_posts() ) : the_post();

    // Основні ACF поля
    $price = get_field( 'price' );
    $old_price = get_field( 'old_price' );
    $in_stock = get_field( 'in_stock' );
    $gallery = get_field( 'gallery' );

    // Отримуємо всі поля з групи Product Details для характеристик
    $all_fields = get_fields();
?>

<div class="container py-5">

    <!-- Breadcrumbs -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
            <li class="breadcrumb-item"><a href="<?php echo get_post_type_archive_link( 'phone' ); ?>">Каталог</a></li>
            <li class="breadcrumb-item active" aria-current="page"><?php the_title(); ?></li>
        </ol>
    </nav>

    <div class="row">
        <!-- Галерея зображень -->
        <div class="col-lg-6 mb-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body p-4">
                    <?php if ( has_post_thumbnail() ) : ?>
                        <img src="<?php the_post_thumbnail_url( 'large' ); ?>"
                             class="img-fluid rounded main-product-image mb-3"
                             alt="<?php the_title_attribute(); ?>"
                             id="mainImage"
                             style="width: 100%; height: 400px; object-fit: contain;">
                    <?php else : ?>
                        <div class="d-flex align-items-center justify-content-center bg-light rounded" style="height: 400px;">
                            <i class="bi bi-phone text-muted" style="font-size: 6rem;"></i>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- Інформація про товар -->
        <div class="col-lg-6">
            <h1 class="h2 fw-bold mb-3"><?php the_title(); ?></h1>

            <?php
            // Відображаємо бренд якщо є
            $brand = get_field( 'brand' );
            if ( $brand ) : ?>
                <p class="text-muted mb-3">
                    <i class="bi bi-tag-fill"></i> Бренд: <strong><?php echo esc_html( $brand ); ?></strong>
                </p>
            <?php endif; ?>

            <!-- Ціна -->
            <div class="mb-4">
                <?php if ( $old_price && $old_price > $price ) : ?>
                    <span class="text-muted text-decoration-line-through h5"><?php echo esc_html( $old_price ); ?> ₴</span>
                    <span class="badge bg-danger ms-2">
                        -<?php echo round( ( ( $old_price - $price ) / $old_price ) * 100 ); ?>%
                    </span>
                    <br>
                <?php endif; ?>
                <span class="h2 text-primary fw-bold"><?php echo esc_html( $price ); ?> ₴</span>
            </div>

            <!-- Наявність -->
            <?php if ( $in_stock ) : ?>
                <p class="text-success fw-bold">
                    <i class="bi bi-check-circle-fill"></i> В наявності
                </p>
            <?php else : ?>
                <p class="text-danger fw-bold">
                    <i class="bi bi-x-circle-fill"></i> Немає в наявності
                </p>
            <?php endif; ?>

            <!-- Характеристики - автоматично з ACF -->
            <?php
            // Поля які не показувати в характеристиках (службові)
            $excluded_fields = array( 'price', 'old_price', 'in_stock', 'gallery', 'brand' );

            // Мітки для полів (можна розширити)
            $field_labels = array(
                'screen_size' => 'Екран',
                'resolution_and_refresh_rate' => 'Роздільна здатність / Частота',
                'processor' => 'Процесор',
                'ram' => 'Оперативна пам\'ять',
                'internal_storage' => 'Вбудована пам\'ять',
                'main_camera' => 'Основна камера',
                'front_camera' => 'Фронтальна камера',
                'battery' => 'Акумулятор',
                'operating_system' => 'Операційна система',
                'networks_and_connectivity' => 'Мережі та зв\'язок',
                'color' => 'Колір',
                'weight' => 'Вага',
                'dimensions' => 'Розміри',
                'sim' => 'SIM-карта',
                'water_resistance' => 'Захист від води',
                'nfc' => 'NFC',
                'wireless_charging' => 'Бездротова зарядка',
            );

            // Перевіряємо чи є характеристики для відображення
            $has_specs = false;
            if ( $all_fields ) {
                foreach ( $all_fields as $key => $value ) {
                    if ( ! in_array( $key, $excluded_fields ) && ! empty( $value ) && ! is_array( $value ) ) {
                        $has_specs = true;
                        break;
                    }
                }
            }

            if ( $has_specs ) :
            ?>
            <div class="card mb-4">
                <div class="card-header bg-light">
                    <h5 class="mb-0"><i class="bi bi-list-check"></i> Характеристики</h5>
                </div>
                <ul class="list-group list-group-flush">
                    <?php
                    foreach ( $all_fields as $field_name => $field_value ) :
                        // Пропускаємо службові поля та порожні значення
                        if ( in_array( $field_name, $excluded_fields ) || empty( $field_value ) || is_array( $field_value ) ) {
                            continue;
                        }

                        // Отримуємо мітку поля
                        if ( isset( $field_labels[ $field_name ] ) ) {
                            $label = $field_labels[ $field_name ];
                        } else {
                            // Якщо мітки немає - форматуємо назву поля
                            $label = ucfirst( str_replace( '_', ' ', $field_name ) );
                        }

                        // Обробка булевих значень
                        if ( is_bool( $field_value ) || $field_value === '1' || $field_value === '0' ) {
                            $display_value = $field_value ? 'Так' : 'Ні';
                        } else {
                            $display_value = esc_html( $field_value );
                        }
                    ?>
                        <li class="list-group-item d-flex justify-content-between">
                            <span><?php echo esc_html( $label ); ?></span>
                            <strong><?php echo $display_value; ?></strong>
                        </li>
                    <?php endforeach; ?>
                </ul>
            </div>
            <?php endif; ?>

            <!-- Кнопки дій -->
            <?php
            $product_id = get_the_ID();
            $is_in_wishlist = awesometheme_is_in_wishlist( $product_id );
            $is_logged_in = is_user_logged_in();
            $login_url = home_url( '/login/' );
            ?>

            <?php if ( $is_logged_in ) : ?>
            <!-- Залогінений користувач -->
                <?php if ( $in_stock ) : ?>
                <!-- Товар в наявності - повний функціонал -->
                <div class="d-flex gap-3 mb-4 align-items-center">
                    <div class="d-flex align-items-center border rounded" style="height: 48px;">
                        <button class="btn btn-light border-0 h-100 px-3" type="button" id="decreaseQty">−</button>
                        <input type="number" class="form-control border-0 text-center" value="1" min="1" max="10" id="productQty" aria-label="Кількість" style="width: 50px; height: 100%;">
                        <button class="btn btn-light border-0 h-100 px-3" type="button" id="increaseQty">+</button>
                    </div>
                    <button type="button" class="btn btn-primary btn-lg add-to-cart-btn flex-grow-1"
                            data-product-id="<?php echo $product_id; ?>">
                        <i class="bi bi-cart-plus"></i> Додати
                    </button>
                    <button type="button"
                            class="btn btn-lg btn-wishlist-single <?php echo $is_in_wishlist ? 'active' : ''; ?>"
                            data-product-id="<?php echo $product_id; ?>"
                            title="<?php echo $is_in_wishlist ? 'Видалити зі списку бажань' : 'Додати до списку бажань'; ?>">
                        <i class="bi <?php echo $is_in_wishlist ? 'bi-heart-fill' : 'bi-heart'; ?>"></i>
                        <span class="d-none d-md-inline ms-1"><?php echo $is_in_wishlist ? 'В списку бажань' : 'До списку бажань'; ?></span>
                    </button>
                </div>
                <?php else : ?>
                <!-- Товару немає в наявності -->
                <div class="d-flex gap-3 mb-4 align-items-center">
                    <div class="d-flex align-items-center border rounded bg-light" style="height: 48px; opacity: 0.5;">
                        <button class="btn btn-light border-0 h-100 px-3" type="button" disabled>−</button>
                        <input type="number" class="form-control border-0 text-center bg-light" value="1" disabled style="width: 50px; height: 100%;">
                        <button class="btn btn-light border-0 h-100 px-3" type="button" disabled>+</button>
                    </div>
                    <button type="button" class="btn btn-secondary btn-lg flex-grow-1" disabled>
                        <i class="bi bi-cart-plus"></i> Немає в наявності
                    </button>
                    <button type="button"
                            class="btn btn-lg btn-wishlist-single <?php echo $is_in_wishlist ? 'active' : ''; ?>"
                            data-product-id="<?php echo $product_id; ?>"
                            title="<?php echo $is_in_wishlist ? 'Видалити зі списку бажань' : 'Додати до списку бажань'; ?>">
                        <i class="bi <?php echo $is_in_wishlist ? 'bi-heart-fill' : 'bi-heart'; ?>"></i>
                        <span class="d-none d-md-inline ms-1"><?php echo $is_in_wishlist ? 'В списку бажань' : 'До списку бажань'; ?></span>
                    </button>
                </div>
                <?php endif; ?>
            <?php else : ?>
            <!-- Незалогінений користувач - перенаправлення на логін -->
            <div class="d-flex gap-3 mb-4 align-items-center flex-wrap">
                <a href="<?php echo esc_url( $login_url ); ?>" class="btn btn-primary btn-lg flex-grow-1 btn-login-required">
                    <i class="bi bi-cart-plus"></i> Додати
                </a>
                <a href="<?php echo esc_url( $login_url ); ?>" class="btn btn-lg btn-outline-secondary btn-login-required">
                    <i class="bi bi-heart"></i>
                    <span class="d-none d-md-inline ms-1">До списку бажань</span>
                </a>
            </div>
            <div class="alert alert-info mb-4">
                <i class="bi bi-info-circle"></i>
                <a href="<?php echo esc_url( $login_url ); ?>" class="alert-link">Увійдіть</a> або
                <a href="<?php echo esc_url( $login_url ); ?>#register" class="alert-link">зареєструйтесь</a>,
                щоб додавати товари до кошика та списку бажань.
            </div>
            <?php endif; ?>

            <!-- Переваги -->
            <div class="row text-center g-3">
                <div class="col-4">
                    <div class="p-3 bg-light rounded">
                        <i class="bi bi-truck h4 text-primary"></i>
                        <p class="small mb-0">Безкоштовна доставка</p>
                    </div>
                </div>
                <div class="col-4">
                    <div class="p-3 bg-light rounded">
                        <i class="bi bi-shield-check h4 text-primary"></i>
                        <p class="small mb-0">Гарантія 12 міс.</p>
                    </div>
                </div>
                <div class="col-4">
                    <div class="p-3 bg-light rounded">
                        <i class="bi bi-arrow-repeat h4 text-primary"></i>
                        <p class="small mb-0">14 днів на повернення</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Опис товару -->
    <div class="row mt-5">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-light">
                    <h5 class="mb-0"><i class="bi bi-file-text"></i> Опис товару</h5>
                </div>
                <div class="card-body">
                    <?php the_content(); ?>
                </div>
            </div>
        </div>
    </div>

    <!-- Схожі товари -->
    <?php
    $related_args = array(
        'post_type'      => 'phone',
        'posts_per_page' => 4,
        'post__not_in'   => array( get_the_ID() ),
        'orderby'        => 'rand',
    );

    // Якщо є бренд, показуємо товари того ж бренду
    $brand_terms = get_the_terms( get_the_ID(), 'phone_brand' );
    if ( $brand_terms && ! is_wp_error( $brand_terms ) ) {
        $related_args['tax_query'] = array(
            array(
                'taxonomy' => 'phone_brand',
                'field'    => 'term_id',
                'terms'    => wp_list_pluck( $brand_terms, 'term_id' ),
            ),
        );
    }

    $related_query = new WP_Query( $related_args );

    if ( $related_query->have_posts() ) :
    ?>
    <div class="mt-5">
        <h3 class="mb-4"><i class="bi bi-collection"></i> Схожі товари</h3>
        <div class="row">
            <?php while ( $related_query->have_posts() ) : $related_query->the_post(); ?>
                <?php get_template_part( 'template-parts/phone-card' ); ?>
            <?php endwhile; ?>
        </div>
    </div>
    <?php
    wp_reset_postdata();
    endif;
    ?>

</div>

<?php
endwhile;
get_footer();
?>

