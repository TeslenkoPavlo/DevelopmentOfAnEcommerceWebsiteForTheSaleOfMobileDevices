<?php
/**
 * Template Part: Phone Filters
 * Фільтри для каталогу телефонів
 */

// Отримуємо унікальні бренди з ACF поля brand
global $wpdb;
$acf_brands = $wpdb->get_col(
    "SELECT DISTINCT meta_value FROM {$wpdb->postmeta} 
     WHERE meta_key = 'brand' AND meta_value != '' 
     ORDER BY meta_value ASC"
);

$categories = get_terms( array(
    'taxonomy'   => 'phone_category',
    'hide_empty' => true,
));

$current_brand = isset( $_GET['brand'] ) ? sanitize_text_field( $_GET['brand'] ) : '';
$current_category = isset( $_GET['phone_category'] ) ? sanitize_text_field( $_GET['phone_category'] ) : '';
$current_min_price = isset( $_GET['min_price'] ) && $_GET['min_price'] !== '' ? intval( $_GET['min_price'] ) : '';
$current_max_price = isset( $_GET['max_price'] ) && $_GET['max_price'] !== '' ? intval( $_GET['max_price'] ) : '';
$current_sort = isset( $_GET['sort'] ) ? sanitize_text_field( $_GET['sort'] ) : '';

// Отримуємо URL архіву телефонів
$archive_url = get_post_type_archive_link( 'phone' );
?>

<div class="card shadow-sm mb-4">
    <div class="card-header bg-primary text-white">
        <h5 class="mb-0"><i class="bi bi-funnel"></i> Фільтри</h5>
    </div>
    <div class="card-body">
        <form method="GET" action="<?php echo esc_url( $archive_url ); ?>">

            <?php if ( ! empty( $acf_brands ) ) : ?>
            <div class="mb-3">
                <label class="form-label fw-bold">Бренд</label>
                <select name="brand" class="form-select">
                    <option value="">Всі бренди</option>
                    <?php foreach ( $acf_brands as $brand_name ) : ?>
                        <option value="<?php echo esc_attr( $brand_name ); ?>"
                                <?php selected( $current_brand, $brand_name ); ?>>
                            <?php echo esc_html( $brand_name ); ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            <?php endif; ?>

            <?php if ( ! empty( $categories ) && ! is_wp_error( $categories ) ) : ?>
            <div class="mb-3">
                <label class="form-label fw-bold">Категорія</label>
                <select name="phone_category" class="form-select">
                    <option value="">Всі категорії</option>
                    <?php foreach ( $categories as $category ) : ?>
                        <option value="<?php echo esc_attr( $category->slug ); ?>"
                                <?php selected( $current_category, $category->slug ); ?>>
                            <?php echo esc_html( $category->name ); ?> (<?php echo $category->count; ?>)
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            <?php endif; ?>

            <div class="mb-3">
                <label class="form-label fw-bold">Ціна ($)</label>
                <div class="row g-2">
                    <div class="col-6">
                        <input type="number" name="min_price" class="form-control"
                               placeholder="Від" min="0" value="<?php echo esc_attr( $current_min_price ); ?>">
                    </div>
                    <div class="col-6">
                        <input type="number" name="max_price" class="form-control"
                               placeholder="До" min="0" value="<?php echo esc_attr( $current_max_price ); ?>">
                    </div>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Сортування</label>
                <select name="sort" class="form-select">
                    <option value="">За замовчуванням</option>
                    <option value="price_asc" <?php selected( $current_sort, 'price_asc' ); ?>>Ціна: від низької</option>
                    <option value="price_desc" <?php selected( $current_sort, 'price_desc' ); ?>>Ціна: від високої</option>
                    <option value="name_asc" <?php selected( $current_sort, 'name_asc' ); ?>>Назва: A-Z</option>
                    <option value="name_desc" <?php selected( $current_sort, 'name_desc' ); ?>>Назва: Z-A</option>
                </select>
            </div>

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-search"></i> Застосувати
                </button>
                <a href="<?php echo esc_url( $archive_url ); ?>" class="btn btn-outline-secondary">
                    <i class="bi bi-x-circle"></i> Скинути
                </a>
            </div>
        </form>
    </div>
</div>

