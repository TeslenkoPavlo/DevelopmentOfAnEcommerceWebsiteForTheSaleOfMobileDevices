<?php
/**
 * Template Name: Checkout
 * Сторінка оформлення замовлення
 */

// Перевіряємо чи користувач залогінений
if ( ! is_user_logged_in() ) {
    wp_redirect( home_url( '/login/' ) );
    exit;
}

// 1. ОТРИМУЄМО ID ПОТОЧНОЇ СТОРІНКИ (це гарантує, що ACF знайде поля)
$page_id = get_queried_object_id();

// 2. ОТРИМУЄМО ДАНІ ACF (передаємо другим параметром ID)
$acf_title          = get_field( 'checkout_page_title', $page_id );
$acf_pickup_address = get_field( 'pickup_address', $page_id );
$acf_cod_text       = get_field( 'cod_commission_text', $page_id );
$acf_privacy_link   = get_field( 'privacy_policy_page', $page_id );

// Логіка заголовка: якщо в ACF пусто, беремо стандартну назву сторінки з адмінки
$final_title = ! empty( $acf_title ) ? $acf_title : get_the_title( $page_id );

// Логіка посилання на конфіденційність:
// 1. Якщо є в ACF -> беремо його.
// 2. Якщо немає -> шукаємо системну сторінку політики WP.
// 3. Якщо і її немає -> просто '#' (щоб не ламалася верстка).
if ( ! empty( $acf_privacy_link ) ) {
    $privacy_url = $acf_privacy_link;
} elseif ( function_exists( 'get_privacy_policy_url' ) && get_privacy_policy_url() ) {
    $privacy_url = get_privacy_policy_url();
} else {
    $privacy_url = '#';
}

// Отримуємо дані користувача
$current_user = wp_get_current_user();
$user_first_name = $current_user->first_name;
$user_last_name = $current_user->last_name;
$user_email = $current_user->user_email;

get_header();

$cart = awesometheme_get_cart();
$cart_total = awesometheme_get_cart_total();

// Якщо кошик порожній, редирект
if ( empty( $cart ) ) {
    $cart_page = get_page_by_path( 'cart' );
    $cart_url = $cart_page ? get_permalink( $cart_page ) : home_url( '/cart/' );
    wp_redirect( $cart_url );
    exit;
}
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item"><a href="<?php echo home_url( '/cart/' ); ?>">Кошик</a></li>
                <li class="breadcrumb-item active" aria-current="page"><?php echo esc_html( $final_title ); ?></li>
            </ol>
        </nav>

        <h1 class="h2 fw-bold mb-4">
            <i class="bi bi-credit-card"></i> <?php echo esc_html( $final_title ); ?>
        </h1>

        <form id="checkoutForm" method="POST">
            <div class="row">
                <div class="col-lg-8">

                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-light">
                            <h5 class="mb-0"><i class="bi bi-person"></i> Контактні дані</h5>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="firstName" class="form-label">Ім'я <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="firstName" name="first_name"
                                           value="<?php echo esc_attr( $user_first_name ); ?>"
                                           maxlength="20" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                           title="Тільки літери, апостроф та дефіс" required>
                                    <div class="invalid-feedback">Введіть коректне ім'я (тільки літери)</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="lastName" class="form-label">Прізвище <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="lastName" name="last_name"
                                           value="<?php echo esc_attr( $user_last_name ); ?>"
                                           maxlength="20" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                           title="Тільки літери, апостроф та дефіс" required>
                                    <div class="invalid-feedback">Введіть коректне прізвище (тільки літери)</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="email" class="form-label">Email <span class="text-danger">*</span></label>
                                    <input type="email" class="form-control" id="email" name="email"
                                           value="<?php echo esc_attr( $user_email ); ?>"
                                           maxlength="50" required>
                                    <div class="invalid-feedback">Введіть коректний email</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="phone" class="form-label">Телефон</label>
                                    <input type="tel" class="form-control" id="phone" name="phone"
                                           placeholder="+380 (XX) XXX-XX-XX" maxlength="19">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-light">
                            <h5 class="mb-0"><i class="bi bi-truck"></i> Доставка</h5>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="delivery"
                                           id="deliveryNovaPoshta" value="nova_poshta" checked>
                                    <label class="form-check-label" for="deliveryNovaPoshta">
                                        <strong>Нова Пошта</strong> <span class="text-muted">- у відділення або поштомат</span> <span class="text-success">- безкоштовно</span>
                                    </label>
                                </div>
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="delivery"
                                           id="deliveryCourier" value="nova_poshta_courier">
                                    <label class="form-check-label" for="deliveryCourier">
                                        <strong>Кур'єрська доставка</strong> <span class="text-muted">- Нова Пошта до дверей</span> <span class="text-success">- безкоштовно</span>
                                    </label>
                                </div>
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="delivery"
                                           id="deliveryUkrPoshta" value="ukr_poshta">
                                    <label class="form-check-label" for="deliveryUkrPoshta">
                                        <strong>Укрпошта</strong> <span class="text-muted">- 3-5 днів</span> <span class="text-success">- безкоштовно</span>
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="delivery"
                                           id="deliveryPickup" value="pickup">
                                    <label class="form-check-label" for="deliveryPickup">
                                        <strong>Самовивіз</strong>

                                        <?php
                                        // ВИВОДИМО АДРЕСУ ТІЛЬКИ ЯКЩО ВОНА Є В ACF
                                        if ( ! empty( $acf_pickup_address ) ) :
                                            ?>
                                            <span class="text-muted">- <?php echo esc_html( $acf_pickup_address ); ?></span>
                                        <?php endif; ?>

                                        <span class="text-success">- безкоштовно</span>
                                    </label>
                                </div>
                            </div>

                            <div id="deliveryAddress">
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="city" class="form-label">Місто *</label>
                                        <input type="text" class="form-control" id="city" name="city"
                                               maxlength="20" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                               title="Тільки літери">
                                        <div class="invalid-feedback">Введіть коректну назву міста</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="warehouse" class="form-label">Відділення / Адреса *</label>
                                        <input type="text" class="form-control" id="warehouse" name="warehouse" maxlength="50">
                                        <div class="invalid-feedback">Введіть адресу доставки</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-light">
                            <h5 class="mb-0"><i class="bi bi-wallet2"></i> Спосіб оплати</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="radio" name="payment"
                                       id="paymentCard" value="liqpay" checked>
                                <label class="form-check-label" for="paymentCard">
                                    <strong><i class="bi bi-credit-card"></i> Оплата карткою онлайн</strong>
                                    <small class="d-block text-muted">Visa / MasterCard через LiqPay</small>
                                    <small class="d-block text-success"><i class="bi bi-check-circle"></i> Без комісії</small>
                                </label>
                            </div>
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="radio" name="payment"
                                       id="paymentCOD" value="cod">
                                <label class="form-check-label" for="paymentCOD">
                                    <strong><i class="bi bi-cash"></i> Накладений платіж</strong>
                                    <small class="d-block text-muted">Оплата при отриманні на пошті</small>

                                    <?php
                                    // ВИВОДИМО ПОПЕРЕДЖЕННЯ ПРО КОМІСІЮ ТІЛЬКИ ЯКЩО ВОНО ЗАПОВНЕНЕ В ACF
                                    if ( ! empty( $acf_cod_text ) ) :
                                        ?>
                                        <small class="d-block text-warning">
                                            <i class="bi bi-info-circle"></i> <?php echo esc_html( $acf_cod_text ); ?>
                                        </small>
                                    <?php endif; ?>

                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-light">
                            <h5 class="mb-0"><i class="bi bi-chat-dots"></i> Коментар до замовлення</h5>
                        </div>
                        <div class="card-body">
                        <textarea class="form-control" name="comment" rows="3"
                                  placeholder="Додаткові побажання до замовлення..."></textarea>
                        </div>
                    </div>

                </div>

                <div class="col-lg-4">
                    <div class="card shadow-sm sticky-top" style="top: 20px;">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-bag-check"></i> Ваше замовлення</h5>
                        </div>
                        <div class="card-body">
                            <div class="order-items mb-3">
                                <?php foreach ( $cart as $product_id => $quantity ) :
                                    $product = get_post( $product_id );
                                    // Тут використовуємо get_field для товару, тому передаємо ID товару
                                    $price = get_field( 'price', $product_id );
                                    $subtotal = $price ? floatval( $price ) * $quantity : 0;
                                    ?>
                                    <div class="d-flex justify-content-between align-items-center mb-2 pb-2 border-bottom">
                                        <div class="d-flex align-items-center">
                                            <?php if ( has_post_thumbnail( $product_id ) ) : ?>
                                                <img src="<?php echo get_the_post_thumbnail_url( $product_id, 'thumbnail' ); ?>"
                                                     class="rounded me-2"
                                                     style="width: 40px; height: 40px; object-fit: contain;">
                                            <?php endif; ?>
                                            <div>
                                                <small class="fw-bold d-block"><?php echo esc_html( $product->post_title ); ?></small>
                                                <small class="text-muted">x<?php echo $quantity; ?></small>
                                            </div>
                                        </div>
                                        <span class="fw-bold"><?php echo number_format( $subtotal, 2 ); ?> ₴</span>
                                    </div>
                                <?php endforeach; ?>
                            </div>

                            <?php
                            $applied_promo = awesometheme_get_applied_promo();
                            $discount = awesometheme_get_promo_discount();
                            $final_total = awesometheme_get_cart_final_total();
                            ?>

                            <div class="d-flex justify-content-between mb-2">
                                <span>Товари:</span>
                                <span><?php echo number_format( $cart_total, 2 ); ?> ₴</span>
                            </div>

                            <?php if ( $applied_promo && $discount > 0 ) : ?>
                                <div class="d-flex justify-content-between mb-2 text-success">
                                    <span>Промокод (<?php echo esc_html( $applied_promo['code'] ); ?>):</span>
                                    <span>-<?php echo number_format( $discount, 2 ); ?> ₴</span>
                                </div>
                                <input type="hidden" name="promo_code" value="<?php echo esc_attr( $applied_promo['code'] ); ?>">
                                <input type="hidden" name="promo_id" value="<?php echo esc_attr( $applied_promo['promo_id'] ); ?>">
                            <?php endif; ?>

                            <div class="d-flex justify-content-between mb-2">
                                <span>Доставка:</span>
                                <span class="text-success" id="deliveryCost">Безкоштовно</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-4">
                                <span class="h5 fw-bold">До сплати:</span>
                                <span class="h5 fw-bold text-primary" id="orderTotal"><?php echo number_format( $final_total, 2 ); ?> ₴</span>
                            </div>

                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="agreeTerms" required>
                                <label class="form-check-label small" for="agreeTerms">
                                    Я погоджуюсь з <a href="<?php echo esc_url( $privacy_url ); ?>">політикою конфіденційності</a>
                                </label>
                            </div>

                            <button type="submit" class="btn btn-success btn-lg w-100">
                                <i class="bi bi-check-circle"></i> Підтвердити замовлення
                            </button>

                            <div class="text-center mt-3">
                                <small class="text-muted">
                                    <i class="bi bi-shield-lock text-success"></i> Безпечна оплата
                                    <i class="bi bi-credit-card text-primary ms-2"></i>
                                </small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </form>

    </div>

    <script>
        jQuery(document).ready(function($) {
            // Збереження даних форми в localStorage (зберігається між переходами)
            var fieldMapping = {
                'firstName': 'first_name',
                'lastName': 'last_name',
                'email': 'email',
                'phone': 'phone',
                'city': 'city',
                'warehouse': 'warehouse'
            };

            // Відновлення даних при завантаженні
            Object.keys(fieldMapping).forEach(function(id) {
                var saved = localStorage.getItem('checkout_' + id);
                if (saved) {
                    $('#' + id).val(saved);
                }
            });

            // Відновлення коментаря
            var savedComment = localStorage.getItem('checkout_comment');
            if (savedComment) {
                $('[name="comment"]').val(savedComment);
            }

            // Відновлення методів доставки та оплати
            var savedDelivery = localStorage.getItem('checkout_delivery');
            if (savedDelivery) {
                $('input[name="delivery"][value="' + savedDelivery + '"]').prop('checked', true).trigger('change');
            }

            var savedPayment = localStorage.getItem('checkout_payment');
            if (savedPayment) {
                $('input[name="payment"][value="' + savedPayment + '"]').prop('checked', true);
            }

            // Збереження при зміні полів
            Object.keys(fieldMapping).forEach(function(id) {
                $('#' + id).on('change input', function() {
                    localStorage.setItem('checkout_' + id, $(this).val());
                });
            });

            // Збереження коментаря
            $('[name="comment"]').on('change input', function() {
                localStorage.setItem('checkout_comment', $(this).val());
            });

            // Збереження методів
            $('input[name="delivery"]').on('change', function() {
                localStorage.setItem('checkout_delivery', $(this).val());
            });

            $('input[name="payment"]').on('change', function() {
                localStorage.setItem('checkout_payment', $(this).val());
            });

            // Валідація імені та прізвища - тільки літери, апостроф, дефіс
            function validateName(input) {
                var value = input.val();
                // Видаляємо все крім літер, апострофа, дефіса та пробілу
                var cleaned = value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
                if (cleaned !== value) {
                    input.val(cleaned);
                }
            }

            $('#firstName, #lastName').on('input', function() {
                validateName($(this));
            });

            // Валідація міста - тільки літери
            $('#city').on('input', function() {
                var value = $(this).val();
                var cleaned = value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
                if (cleaned !== value) {
                    $(this).val(cleaned);
                }
            });

            // Автоформатування телефону +380 (XX) XXX-XX-XX
            $('#phone').on('focus', function() {
                if (!$(this).val()) {
                    $(this).val('+380 ');
                }
            });

            $('#phone').on('input', function(e) {
                var cursorPos = this.selectionStart;
                var oldValue = $(this).val();
                var value = oldValue.replace(/\D/g, ''); // Тільки цифри

                // Якщо починається з 380, залишаємо
                if (!value.startsWith('380')) {
                    if (value.startsWith('80')) {
                        value = '3' + value;
                    } else if (value.startsWith('0')) {
                        value = '38' + value;
                    } else if (value.length > 0 && !value.startsWith('3')) {
                        value = '380' + value;
                    }
                }

                // Обмежуємо до 12 цифр (380 + 9 цифр)
                value = value.substring(0, 12);

                // Форматуємо
                var formatted = '+';
                if (value.length > 0) {
                    formatted += value.substring(0, 3); // 380
                }
                if (value.length > 3) {
                    formatted += ' (' + value.substring(3, 5); // (XX
                }
                if (value.length > 5) {
                    formatted += ') ' + value.substring(5, 8); // ) XXX
                }
                if (value.length > 8) {
                    formatted += '-' + value.substring(8, 10); // -XX
                }
                if (value.length > 10) {
                    formatted += '-' + value.substring(10, 12); // -XX
                }

                // Якщо поле порожнє або тільки +380
                if (value.length < 3) {
                    formatted = '+380 ';
                }

                $(this).val(formatted);
            });

            // Дозволяємо Backspace і Delete
            $('#phone').on('keydown', function(e) {
                // Не блокуємо backspace, delete, стрілки, tab
                var allowedKeys = [8, 46, 37, 38, 39, 40, 9];
                if (allowedKeys.indexOf(e.keyCode) !== -1) {
                    return true;
                }
            });

            // Валідація телефону
            function isValidPhone(phone) {
                var digits = phone.replace(/\D/g, '');
                return digits.length === 12; // 380 + 9 цифр
            }

            // Валідація форми перед відправкою
            $('#checkoutForm').on('submit', function(e) {
                var isValid = true;

                // Перевірка імені
                var firstName = $('#firstName').val().trim();
                if (!/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(firstName) || firstName.length < 2) {
                    $('#firstName').addClass('is-invalid');
                    isValid = false;
                } else {
                    $('#firstName').removeClass('is-invalid').addClass('is-valid');
                }

                // Перевірка прізвища
                var lastName = $('[name="last_name"]').val().trim();
                if (!/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(lastName) || lastName.length < 2) {
                    $('[name="last_name"]').addClass('is-invalid');
                    isValid = false;
                } else {
                    $('[name="last_name"]').removeClass('is-invalid').addClass('is-valid');
                }

                // Перевірка телефону (необов'язковий, але якщо заповнений - перевіряємо формат)
                var phoneVal = $('#phone').val().trim();
                var phoneDigits = phoneVal.replace(/\D/g, '');
                // Якщо телефон заповнений (більше ніж просто +380) - перевіряємо
                if (phoneDigits.length > 3 && phoneDigits.length !== 12) {
                    $('#phone').addClass('is-invalid');
                    isValid = false;
                } else {
                    $('#phone').removeClass('is-invalid').addClass('is-valid');
                }

                // Перевірка міста (якщо не самовивіз)
                var delivery = $('input[name="delivery"]:checked').val();
                if (delivery !== 'pickup') {
                    var city = $('#city').val().trim();
                    if (!/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(city) || city.length < 2) {
                        $('#city').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#city').removeClass('is-invalid').addClass('is-valid');
                    }

                    var warehouse = $('#warehouse').val().trim();
                    if (warehouse.length < 3) {
                        $('#warehouse').addClass('is-invalid');
                        isValid = false;
                    } else {
                        $('#warehouse').removeClass('is-invalid').addClass('is-valid');
                    }
                }

                if (!isValid) {
                    e.preventDefault();
                    // Прокрутка до першого невалідного поля
                    $('.is-invalid:first').focus();
                }
            });

            // Прибирання класу is-invalid при введенні
            $('input, textarea').on('input', function() {
                $(this).removeClass('is-invalid');
            });
        });
    </script>

<?php get_footer(); ?>