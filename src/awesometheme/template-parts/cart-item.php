<?php
/**
 * Template Part: Cart Item
 * Виводить один товар у кошику
 */

$product_id = isset( $args['product_id'] ) ? $args['product_id'] : 0;
$quantity = isset( $args['quantity'] ) ? $args['quantity'] : 1;

if ( ! $product_id ) return;

$product = get_post( $product_id );
if ( ! $product || $product->post_type !== 'phone' ) return;

$price = get_field( 'price', $product_id );
$subtotal = $price ? floatval( $price ) * $quantity : 0;
?>

<tr class="cart-item" data-product-id="<?php echo esc_attr( $product_id ); ?>">
    <td class="align-middle">
        <div class="d-flex align-items-center">
            <?php if ( has_post_thumbnail( $product_id ) ) : ?>
                <img src="<?php echo get_the_post_thumbnail_url( $product_id, 'thumbnail' ); ?>"
                     alt="<?php echo esc_attr( $product->post_title ); ?>"
                     class="rounded me-3"
                     style="width: 60px; height: 60px; object-fit: contain;">
            <?php endif; ?>
            <div>
                <a href="<?php echo get_permalink( $product_id ); ?>" class="text-decoration-none fw-bold">
                    <?php echo esc_html( $product->post_title ); ?>
                </a>
            </div>
        </div>
    </td>
    <td class="align-middle text-center">
        <?php echo number_format( floatval( $price ), 2 ); ?> ₴
    </td>
    <td class="align-middle">
        <div class="input-group input-group-sm" style="max-width: 120px;">
            <button class="btn btn-outline-secondary quantity-btn" type="button" data-action="decrease">
                <i class="bi bi-dash"></i>
            </button>
            <input type="number" class="form-control text-center quantity-input"
                   value="<?php echo esc_attr( $quantity ); ?>"
                   min="1" max="10">
            <button class="btn btn-outline-secondary quantity-btn" type="button" data-action="increase">
                <i class="bi bi-plus"></i>
            </button>
        </div>
    </td>
    <td class="align-middle text-center fw-bold subtotal">
        <?php echo number_format( $subtotal, 2 ); ?> ₴
    </td>
    <td class="align-middle text-center">
        <button type="button" class="btn btn-sm btn-outline-danger remove-from-cart-btn">
            <i class="bi bi-trash"></i>
        </button>
    </td>
</tr>

