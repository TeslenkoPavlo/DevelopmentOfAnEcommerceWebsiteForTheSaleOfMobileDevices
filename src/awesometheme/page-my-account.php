<?php
/**
 * Template Name: Особистий кабінет
 * Сторінка профілю користувача
 */

// Якщо користувач не авторизований - редирект на сторінку входу
if ( ! is_user_logged_in() ) {
    $login_page = get_page_by_path( 'login' );
    $login_url = $login_page ? get_permalink( $login_page ) : wp_login_url();
    wp_redirect( $login_url );
    exit;
}

$current_user = wp_get_current_user();
$active_tab = isset( $_GET['tab'] ) ? sanitize_text_field( $_GET['tab'] ) : 'dashboard';


// Обробка зміни пароля
$password_updated = false;
$password_error = '';

if ( isset( $_POST['password_action'] ) && $_POST['password_action'] === 'change_password' ) {
    $my_account_page = get_page_by_path( 'my-account' );
    $redirect_url = $my_account_page ? get_permalink( $my_account_page ) : home_url( '/my-account/' );

    if ( ! wp_verify_nonce( $_POST['password_nonce'], 'change_password_' . $current_user->ID ) ) {
        $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'security' ), $redirect_url );
        wp_safe_redirect( $redirect_url );
        exit;
    } else {
        $current_password = $_POST['current_password'];
        $new_password = $_POST['new_password'];
        $confirm_password = $_POST['confirm_password'];

        // Перевіряємо поточний пароль
        if ( ! wp_check_password( $current_password, $current_user->user_pass, $current_user->ID ) ) {
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'wrong' ), $redirect_url );
        } elseif ( strlen( $new_password ) < 8 ) {
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'short' ), $redirect_url );
        } elseif ( ! preg_match( '/[A-Z]/', $new_password ) ) {
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'no_upper' ), $redirect_url );
        } elseif ( ! preg_match( '/[0-9]/', $new_password ) ) {
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'no_digit' ), $redirect_url );
        } elseif ( $new_password !== $confirm_password ) {
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_error' => 'mismatch' ), $redirect_url );
        } else {
            wp_set_password( $new_password, $current_user->ID );
            // Переавторизація
            wp_set_auth_cookie( $current_user->ID );
            $redirect_url = add_query_arg( array( 'tab' => 'security', 'pwd_updated' => '1' ), $redirect_url );
        }
        wp_safe_redirect( $redirect_url );
        exit;
    }
}

// Перевіряємо статус після редиректу
if ( isset( $_GET['pwd_updated'] ) && $_GET['pwd_updated'] === '1' ) {
    $password_updated = true;
    $active_tab = 'security';
}
if ( isset( $_GET['pwd_error'] ) ) {
    $active_tab = 'security';
    switch ( $_GET['pwd_error'] ) {
        case 'security':
            $password_error = 'Помилка безпеки. Спробуйте ще раз.';
            break;
        case 'wrong':
            $password_error = 'Поточний пароль невірний';
            break;
        case 'short':
            $password_error = 'Новий пароль повинен містити мінімум 8 символів';
            break;
        case 'no_upper':
            $password_error = 'Пароль повинен містити хоча б одну велику літеру';
            break;
        case 'no_digit':
            $password_error = 'Пароль повинен містити хоча б одну цифру';
            break;
        case 'mismatch':
            $password_error = 'Паролі не співпадають';
            break;
    }
}

// Обробка видалення акаунту (до get_header для коректного редиректу)
if ( isset( $_POST['delete_action'] ) && $_POST['delete_action'] === 'delete_account' ) {
    if ( wp_verify_nonce( $_POST['delete_nonce'], 'delete_account_' . $current_user->ID ) ) {
        require_once( ABSPATH . 'wp-admin/includes/user.php' );
        wp_delete_user( $current_user->ID );
        wp_safe_redirect( home_url() );
        exit;
    }
}

get_header();

// Оновлюємо дані користувача після можливих змін
$current_user = wp_get_current_user();
$just_registered = isset( $_GET['registered'] ) && $_GET['registered'] === '1';

// Базовий URL сторінки (визначаємо тут для використання у формах)
$my_account_page = get_page_by_path( 'my-account' );
$page_url = $my_account_page ? get_permalink( $my_account_page ) : home_url( '/my-account/' );


// Отримуємо додаткові дані
$last_login = get_user_meta( $current_user->ID, 'last_login', true );

// --- ACF: Отримуємо дані полів ---
// Якщо поле пусте, зміна буде false або empty string
$txt_dash     = get_field('menu_title_dashboard');
$txt_profile  = get_field('menu_title_profile');
$txt_orders   = get_field('menu_title_orders');
$txt_wishlist = get_field('menu_title_wishlist');
$txt_security = get_field('menu_title_security');
$txt_welcome  = get_field('dashboard_welcome_text');

// Повідомлення про пусті розділи
$msg_no_orders_title    = get_field('msg_no_orders_title');
$msg_no_orders_text     = get_field('msg_no_orders_text');
$msg_wishlist_empty_title = get_field('msg_wishlist_empty_title');
$msg_wishlist_empty_text  = get_field('msg_wishlist_empty_text');
?>

    <div class="container py-5">

        <?php if ( $just_registered ) : ?>
            <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>
                <strong>Вітаємо!</strong> Ваш акаунт успішно створено. Тепер ви можете користуватися всіма перевагами нашого магазину.
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <?php endif; ?>

        <div class="row">
            <div class="col-lg-3 mb-4">
                <div class="card shadow-sm">
                    <div class="card-body text-center py-4">
                        <div class="avatar-upload-wrapper position-relative d-inline-block mb-3">
                            <label for="avatarUploadInput" class="avatar-clickable" title="Натисніть, щоб змінити фото">
                                <?php
                                $sidebar_avatar = get_user_meta( $current_user->ID, 'custom_avatar', true );
                                if ( $sidebar_avatar ) {
                                    echo '<img src="' . esc_url( $sidebar_avatar ) . '" alt="Аватар" class="rounded-circle" id="sidebarAvatar" style="width: 100px; height: 100px; object-fit: cover; cursor: pointer;">';
                                } else {
                                    echo '<img src="' . esc_url( get_avatar_url( $current_user->ID, array( 'size' => 100 ) ) ) . '" alt="Аватар" class="rounded-circle" id="sidebarAvatar" style="width: 100px; height: 100px; object-fit: cover; cursor: pointer;">';
                                }
                                ?>
                                <div class="avatar-overlay">
                                    <i class="bi bi-camera-fill"></i>
                                </div>
                            </label>
                            <input type="file" id="avatarUploadInput" accept="image/jpeg,image/png,image/gif" style="display: none;">

                            <div class="avatar-loading" id="avatarLoading" style="display: none;">
                                <div class="spinner-border spinner-border-sm text-primary" role="status">
                                    <span class="visually-hidden">Завантаження...</span>
                                </div>
                            </div>
                        </div>

                        <h5 class="mb-1" id="sidebarDisplayName"><?php echo esc_html( $current_user->display_name ); ?></h5>
                        <p class="text-muted small mb-0" id="sidebarEmail"><?php echo esc_html( $current_user->user_email ); ?></p>

                        <div id="avatarMessage" class="mt-2" style="display: none;"></div>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">
                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'dashboard', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'dashboard' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                <i class="bi bi-speedometer2 me-2"></i>
                                <?php if ( ! empty( $txt_dash ) ) echo esc_html( $txt_dash ); ?>
                            </a>
                        </li>
                        <li class="list-group-item">
                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'profile', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'profile' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                <i class="bi bi-person me-2"></i>
                                <?php if ( ! empty( $txt_profile ) ) echo esc_html( $txt_profile ); ?>
                            </a>
                        </li>
                        <li class="list-group-item">
                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'orders', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'orders' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                <i class="bi bi-bag me-2"></i>
                                <?php if ( ! empty( $txt_orders ) ) echo esc_html( $txt_orders ); ?>
                            </a>
                        </li>
                        <li class="list-group-item">
                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'wishlist', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'wishlist' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                <i class="bi bi-heart me-2"></i>
                                <?php if ( ! empty( $txt_wishlist ) ) echo esc_html( $txt_wishlist ); ?>
                            </a>
                        </li>
                        <li class="list-group-item">
                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'security', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'security' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                <i class="bi bi-shield-lock me-2"></i>
                                <?php if ( ! empty( $txt_security ) ) echo esc_html( $txt_security ); ?>
                            </a>
                        </li>
                        <?php if ( current_user_can( 'administrator' ) ) : ?>
                            <li class="list-group-item">
                                <a href="<?php echo esc_url( add_query_arg( 'tab', 'admin', $page_url ) ); ?>" class="text-decoration-none d-block <?php echo $active_tab === 'admin' ? 'fw-bold text-primary' : 'text-dark'; ?>">
                                    <i class="bi bi-gear-fill me-2"></i> Адмін панель
                                </a>
                            </li>
                        <?php endif; ?>
                        <li class="list-group-item">
                            <a href="<?php echo wp_logout_url( home_url() ); ?>" class="text-decoration-none d-block text-danger">
                                <i class="bi bi-box-arrow-right me-2"></i> Вийти
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <div class="col-lg-9">
                <?php if ( $active_tab === 'dashboard' ) : ?>
                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">
                                <i class="bi bi-speedometer2 me-2"></i>
                                <?php if ( ! empty( $txt_dash ) ) echo esc_html( $txt_dash ); ?>
                            </h5>
                        </div>
                        <div class="card-body">
                            <p class="mb-4">Вітаємо, <strong><?php echo esc_html( $current_user->display_name ); ?></strong>!
                                <?php if ( ! empty( $txt_welcome ) ) : ?>
                                    <?php echo esc_html( $txt_welcome ); ?>
                                <?php endif; ?>
                            </p>

                            <div class="row g-3">
                                <div class="col-md-4">
                                    <div class="card bg-light h-100">
                                        <div class="card-body text-center">
                                            <i class="bi bi-bag display-4 text-primary mb-3"></i>
                                            <?php if ( ! empty( $txt_orders ) ) : ?>
                                                <h6><?php echo esc_html( $txt_orders ); ?></h6>
                                            <?php endif; ?>
                                            <p class="text-muted small mb-0">Переглянути історію покупок</p>
                                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'orders', $page_url ) ); ?>" class="stretched-link"></a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-light h-100">
                                        <div class="card-body text-center">
                                            <i class="bi bi-heart display-4 text-danger mb-3"></i>
                                            <?php if ( ! empty( $txt_wishlist ) ) : ?>
                                                <h6><?php echo esc_html( $txt_wishlist ); ?></h6>
                                            <?php endif; ?>
                                            <p class="text-muted small mb-0">Збережені товари</p>
                                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'wishlist', $page_url ) ); ?>" class="stretched-link"></a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="card bg-light h-100">
                                        <div class="card-body text-center">
                                            <i class="bi bi-person display-4 text-success mb-3"></i>
                                            <?php if ( ! empty( $txt_profile ) ) : ?>
                                                <h6><?php echo esc_html( $txt_profile ); ?></h6>
                                            <?php endif; ?>
                                            <p class="text-muted small mb-0">Редагувати дані</p>
                                            <a href="<?php echo esc_url( add_query_arg( 'tab', 'profile', $page_url ) ); ?>" class="stretched-link"></a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <?php
                    $user_orders_count = count( awesometheme_get_user_orders( $current_user->ID ) );
                    ?>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <div class="card shadow-sm">
                                <div class="card-body">
                                    <div class="d-flex align-items-center">
                                        <div class="flex-shrink-0">
                                            <i class="bi bi-bag-check display-6 text-success"></i>
                                        </div>
                                        <div class="flex-grow-1 ms-3">
                                            <h6 class="mb-0">Замовлень</h6>
                                            <p class="text-muted mb-0"><?php echo $user_orders_count; ?> шт.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card shadow-sm">
                                <div class="card-body">
                                    <div class="d-flex align-items-center">
                                        <div class="flex-shrink-0">
                                            <i class="bi bi-calendar3 display-6 text-info"></i>
                                        </div>
                                        <div class="flex-grow-1 ms-3">
                                            <h6 class="mb-0">Дата реєстрації</h6>
                                            <p class="text-muted mb-0"><?php echo date_i18n( 'd.m.Y', strtotime( $current_user->user_registered ) ); ?></p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card shadow-sm">
                                <div class="card-body">
                                    <div class="d-flex align-items-center">
                                        <div class="flex-shrink-0">
                                            <i class="bi bi-cart display-6 text-warning"></i>
                                        </div>
                                        <div class="flex-grow-1 ms-3">
                                            <h6 class="mb-0">Товарів у кошику</h6>
                                            <p class="text-muted mb-0"><?php echo awesometheme_get_cart_count(); ?> шт.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                <?php elseif ( $active_tab === 'profile' ) : ?>
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">
                                <i class="bi bi-person me-2"></i>
                                <?php if ( ! empty( $txt_profile ) ) echo esc_html( $txt_profile ); ?>
                            </h5>
                        </div>
                        <div class="card-body">
                            <div id="profileAlert" style="display: none;"></div>

                            <form id="profileForm" autocomplete="off">
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label for="firstName" class="form-label">Ім'я <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="firstName" name="first_name"
                                               value="<?php echo esc_attr( $current_user->first_name ); ?>"
                                               maxlength="20" required>
                                        <div class="invalid-feedback">Введіть коректне ім'я (тільки літери, мін. 2 символи)</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="lastName" class="form-label">Прізвище <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="lastName" name="last_name"
                                               value="<?php echo esc_attr( $current_user->last_name ); ?>"
                                               maxlength="20" required>
                                        <div class="invalid-feedback">Введіть коректне прізвище (тільки літери, мін. 2 символи)</div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="displayName" class="form-label">Відображуване ім'я</label>
                                    <input type="text" class="form-control" id="displayName"
                                           value="<?php echo esc_attr( $current_user->display_name ); ?>"
                                           readonly>
                                    <small class="text-muted">Автоматично формується з імені та прізвища</small>
                                </div>

                                <div class="mb-3">
                                    <label for="email" class="form-label">Email <span class="text-danger">*</span></label>
                                    <input type="email" class="form-control" id="email" name="email"
                                           value="<?php echo esc_attr( $current_user->user_email ); ?>"
                                           maxlength="50" required placeholder="example@gmail.com">
                                    <div class="invalid-feedback">Email повинен закінчуватися на @gmail.com</div>
                                </div>

                                <button type="submit" class="btn btn-primary" id="saveProfileBtn">
                                    <i class="bi bi-check2 me-2"></i> Зберегти зміни
                                </button>
                            </form>

                            <script>
                                jQuery(document).ready(function($) {
                                    // Валідація імені
                                    $('#firstName').on('input', function() {
                                        this.value = this.value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
                                        updateDisplayName();
                                    });

                                    // Валідація прізвища
                                    $('#lastName').on('input', function() {
                                        this.value = this.value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
                                        updateDisplayName();
                                    });

                                    // Оновлення відображуваного імені
                                    function updateDisplayName() {
                                        var firstName = $('#firstName').val().trim();
                                        var lastName = $('#lastName').val().trim();
                                        var displayName = firstName + (lastName ? ' ' + lastName : '');
                                        $('#displayName').val(displayName);
                                    }

                                    // Функція валідації email
                                    function isValidEmail(email) {
                                        // Перевірка що email закінчується на @gmail.com
                                        var gmailRegex = /^[a-zA-Z0-9._%+-]+@gmail\.com$/i;
                                        return gmailRegex.test(email);
                                    }

                                    // Валідація email при введенні
                                    $('#email').on('input blur', function() {
                                        var email = $(this).val().trim();
                                        if (email && !isValidEmail(email)) {
                                            $(this).addClass('is-invalid');
                                        } else {
                                            $(this).removeClass('is-invalid');
                                        }
                                    });

                                    // AJAX відправка форми
                                    $('#profileForm').on('submit', function(e) {
                                        e.preventDefault();

                                        // Перевірка email перед відправкою
                                        var email = $('#email').val().trim();
                                        if (!isValidEmail(email)) {
                                            $('#email').addClass('is-invalid');
                                            $('#profileAlert').html('<div class="alert alert-danger alert-dismissible fade show"><i class="bi bi-exclamation-circle me-2"></i>Email повинен закінчуватися на @gmail.com<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>').show();
                                            return;
                                        }

                                        var $btn = $('#saveProfileBtn');
                                        var originalText = $btn.html();
                                        $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-2"></span>Збереження...');

                                        $.ajax({
                                            url: awesometheme_ajax.ajax_url,
                                            type: 'POST',
                                            data: {
                                                action: 'update_profile',
                                                nonce: awesometheme_ajax.nonce,
                                                first_name: $('#firstName').val(),
                                                last_name: $('#lastName').val(),
                                                email: $('#email').val()
                                            },
                                            success: function(response) {
                                                if (response.success) {
                                                    // Оновлюємо дані на сторінці
                                                    $('#sidebarDisplayName').text(response.data.display_name);
                                                    $('#sidebarEmail').text(response.data.email);
                                                    $('#displayName').val(response.data.display_name);

                                                    // Показуємо повідомлення про успіх
                                                    $('#profileAlert').html('<div class="alert alert-success alert-dismissible fade show"><i class="bi bi-check-circle me-2"></i>' + response.data.message + '<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>').show();
                                                } else {
                                                    $('#profileAlert').html('<div class="alert alert-danger alert-dismissible fade show"><i class="bi bi-exclamation-circle me-2"></i>' + response.data + '<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>').show();
                                                }
                                                $btn.prop('disabled', false).html(originalText);
                                            },
                                            error: function() {
                                                $('#profileAlert').html('<div class="alert alert-danger">Помилка з\'єднання. Спробуйте ще раз.</div>').show();
                                                $btn.prop('disabled', false).html(originalText);
                                            }
                                        });
                                    });
                                });
                            </script>
                        </div>
                    </div>

                <?php elseif ( $active_tab === 'orders' ) : ?>
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-bag me-2"></i>
                                <?php if ( ! empty( $txt_orders ) ) echo esc_html( $txt_orders ); ?>
                            </h5>
                            <?php
                            $user_orders = awesometheme_get_user_orders( $current_user->ID );
                            if ( ! empty( $user_orders ) ) :
                                ?>
                                <button type="button" class="btn btn-sm btn-outline-light" id="deleteAllOrdersBtn">
                                    <i class="bi bi-trash"></i> Видалити всі
                                </button>
                            <?php endif; ?>
                        </div>
                        <div class="card-body">
                            <?php
                            if ( ! empty( $user_orders ) ) :
                                $status_labels = array(
                                        'pending'    => array( 'label' => 'Очікує оплати', 'class' => 'bg-warning text-dark' ),
                                        'processing' => array( 'label' => 'В обробці', 'class' => 'bg-info' ),
                                        'paid'       => array( 'label' => 'Оплачено', 'class' => 'bg-success' ),
                                        'completed'  => array( 'label' => 'Виконано', 'class' => 'bg-secondary' ),
                                        'cancelled'  => array( 'label' => 'Скасовано', 'class' => 'bg-danger' ),
                                );
                                $payment_labels = array( 'cod' => 'Накладений платіж', 'liqpay' => 'LiqPay', 'wayforpay' => 'WayForPay', 'card' => 'Картка' );
                                $delivery_labels = array(
                                        'nova_poshta' => 'Нова Пошта',
                                        'nova_poshta_courier' => 'Кур\'єрська доставка (Нова Пошта)',
                                        'ukr_poshta' => 'Укрпошта',
                                        'pickup' => 'Самовивіз (м. Полтава)'
                                );
                                ?>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                        <tr>
                                            <th>Номер</th>
                                            <th>Дата</th>
                                            <th>Статус</th>
                                            <th>Сума</th>
                                            <th class="text-center">Дії</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <?php foreach ( $user_orders as $order_number => $order ) :
                                            // Визначаємо статус з урахуванням методу оплати
                                            if ( $order['status'] === 'pending' && isset( $order['payment_method'] ) && $order['payment_method'] === 'invoice' ) {
                                                $status = array( 'label' => 'Очікує рахунку', 'class' => 'bg-info' );
                                            } elseif ( $order['status'] === 'pending' && isset( $order['payment_method'] ) && $order['payment_method'] === 'cod' ) {
                                                $status = array( 'label' => 'Очікує відправки', 'class' => 'bg-warning text-dark' );
                                            } else {
                                                $status = isset( $status_labels[ $order['status'] ] ) ? $status_labels[ $order['status'] ] : array( 'label' => $order['status'], 'class' => 'bg-secondary' );
                                            }

                                            // Формуємо items окремо
                                            $order_items = array();
                                            foreach ( $order['items'] as $pid => $qty ) {
                                                $p = get_post( $pid );
                                                $pr = get_field( 'price', $pid );
                                                $order_items[] = array(
                                                        'id' => $pid,
                                                        'title' => $p ? $p->post_title : 'Товар #'.$pid,
                                                        'quantity' => $qty,
                                                        'price' => number_format( floatval($pr), 2 ),
                                                        'subtotal' => number_format( floatval($pr) * $qty, 2 ),
                                                        'url' => $p ? get_permalink($pid) : ''
                                                );
                                            }

                                            $order_data = array(
                                                    'order_number' => $order_number,
                                                    'short_number' => substr( $order_number, -8 ),
                                                    'created_at' => wp_date( 'd.m.Y', strtotime( $order['created_at'] ) ),
                                                    'status' => $order['status'],
                                                    'status_label' => $status['label'],
                                                    'status_class' => $status['class'],
                                                    'total' => number_format( $order['total'], 2 ),
                                                    'subtotal' => number_format( $order['subtotal'], 2 ),
                                                    'discount' => $order['discount'],
                                                    'discount_formatted' => number_format( $order['discount'], 2 ),
                                                    'promo_code' => isset( $order['promo']['code'] ) ? $order['promo']['code'] : '',
                                                    'payment_method' => $payment_labels[ $order['payment_method'] ] ?? $order['payment_method'],
                                                    'delivery_method' => $delivery_labels[ $order['delivery']['method'] ] ?? $order['delivery']['method'],
                                                    'delivery_city' => $order['delivery']['city'] ?? '',
                                                    'delivery_warehouse' => $order['delivery']['warehouse'] ?? '',
                                                    'customer' => $order['customer'],
                                                    'comment' => $order['comment'] ?? '',
                                                    'transaction_id' => isset($order['payment_info']['transaction_id']) ? $order['payment_info']['transaction_id'] : '',
                                                    'items' => $order_items,
                                            );
                                            $order_json = htmlspecialchars( json_encode( $order_data ), ENT_QUOTES, 'UTF-8' );
                                            ?>
                                            <tr data-order-number="<?php echo esc_attr( $order_number ); ?>">
                                                <td><strong>#<?php echo esc_html( substr( $order_number, -8 ) ); ?></strong></td>
                                                <td><?php echo wp_date( 'd.m.Y', strtotime( $order['created_at'] ) ); ?></td>
                                                <td><span class="badge <?php echo $status['class']; ?>"><?php echo $status['label']; ?></span></td>
                                                <td><strong><?php echo number_format( $order['total'], 2 ); ?> ₴</strong></td>
                                                <td class="text-center">
                                                    <button type="button" class="btn btn-sm btn-primary order-details-btn" data-order='<?php echo $order_json; ?>'><i class="bi bi-eye"></i> Деталі</button>
                                                </td>
                                            </tr>
                                        <?php endforeach; ?>
                                        </tbody>
                                    </table>
                                </div>
                            <?php else : ?>
                                <div class="text-center py-5">
                                    <i class="bi bi-bag-x display-1 text-muted"></i>
                                    <?php if ( ! empty( $msg_no_orders_title ) ) : ?>
                                        <h4 class="mt-3"><?php echo esc_html( $msg_no_orders_title ); ?></h4>
                                    <?php endif; ?>

                                    <?php if ( ! empty( $msg_no_orders_text ) ) : ?>
                                        <p class="text-muted"><?php echo esc_html( $msg_no_orders_text ); ?></p>
                                    <?php endif; ?>
                                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-primary"><i class="bi bi-grid me-2"></i> Перейти до каталогу</a>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>

                    <div class="order-modal-overlay" id="orderDetailsModal">
                        <div class="order-modal">
                            <div class="order-modal-header"><h5><i class="bi bi-bag-check"></i> Замовлення <span id="modalOrderNumber"></span></h5><button type="button" class="order-modal-close" id="closeOrderModal">&times;</button></div>
                            <div class="order-modal-body" id="modalOrderBody"></div>
                            <div class="order-modal-footer"><button type="button" class="btn btn-danger" id="deleteOrderFromModal"><i class="bi bi-trash"></i> Видалити</button><button type="button" class="btn btn-secondary" id="closeOrderModalBtn">Закрити</button></div>
                        </div>
                    </div>

                    <div class="order-modal-overlay delete-confirm-overlay" id="deleteConfirmModal">
                        <div class="order-modal" style="max-width:400px">
                            <div class="order-modal-header" style="background:#dc3545"><h5><i class="bi bi-exclamation-triangle"></i> Підтвердження</h5><button type="button" class="order-modal-close" id="closeDeleteModal">&times;</button></div>
                            <div class="order-modal-body text-center py-4"><i class="bi bi-trash display-1 text-danger mb-3"></i><p id="deleteConfirmText">Ви впевнені?</p><p class="text-muted small">Цю дію неможливо скасувати.</p></div>
                            <div class="order-modal-footer" style="justify-content:center"><button type="button" class="btn btn-secondary me-2" id="cancelDeleteBtn">Скасувати</button><button type="button" class="btn btn-danger" id="confirmDeleteBtn"><i class="bi bi-trash"></i> Видалити</button></div>
                        </div>
                    </div>

                    <style>
                        .order-modal-overlay{display:none;position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(0,0,0,0.6);z-index:9999;justify-content:center;align-items:flex-start;padding:15px;overflow-y:auto}
                        .order-modal-overlay.show{display:flex}
                        .order-modal-overlay.delete-confirm-overlay{z-index:10000;background:rgba(0,0,0,0.4)}
                        .order-modal-overlay.delete-confirm-overlay .order-modal{margin:15vh auto auto auto}
                        .order-modal{background:#fff;border-radius:12px;width:100%;max-width:700px;max-height:80vh;display:flex;flex-direction:column;box-shadow:0 20px 60px rgba(0,0,0,0.3);animation:orderModalIn .3s ease;margin:10vh auto auto auto}
                        @keyframes orderModalIn{from{opacity:0;transform:scale(0.95)}to{opacity:1;transform:scale(1)}}
                        .order-modal-header{display:flex;justify-content:space-between;align-items:center;padding:15px 20px;background:linear-gradient(135deg,#0d6efd,#0a58ca);color:#fff;border-radius:12px 12px 0 0}
                        .order-modal-header h5{margin:0;font-weight:600}
                        .order-modal-close{background:none;border:none;color:#fff;font-size:28px;cursor:pointer;line-height:1;opacity:.8}
                        .order-modal-close:hover{opacity:1}
                        .order-modal-body{padding:20px;overflow-y:auto;flex:1}
                        .order-modal-footer{display:flex;justify-content:space-between;padding:15px 20px;border-top:1px solid #eee;background:#f8f9fa;border-radius:0 0 12px 12px}
                        .order-info-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:15px;margin-bottom:20px}
                        .order-info-item{background:#f8f9fa;padding:12px 15px;border-radius:8px}
                        .order-info-item label{display:block;font-size:12px;color:#6c757d;margin-bottom:4px;text-transform:uppercase}
                        .order-info-item span{font-weight:600;color:#212529}
                        .order-items-table{width:100%;border-collapse:collapse}
                        .order-items-table th{background:#e9ecef;padding:10px 12px;text-align:left;font-size:13px;text-transform:uppercase}
                        .order-items-table td{padding:12px;border-bottom:1px solid #eee}
                        .order-total-row{background:#e8f4ea;font-weight:600}
                        @media(max-width:576px){.order-info-grid{grid-template-columns:1fr}.order-modal{max-height:85vh}.order-modal-footer{flex-direction:column;gap:10px}.order-modal-footer .btn{width:100%}.order-modal-body{padding:15px}}
                    </style>

                    <script>
                        jQuery(document).ready(function($){
                            // (JS код без змін)
                            // ...
                            var currentOrderNumber = null;
                            var deleteMode = 'single';

                            // Функція для показу повідомлення про відсутність замовлень
                            function showEmptyOrdersMessage() {
                                var emptyHtml = '<div class="text-center py-5">' +
                                    '<i class="bi bi-bag-x display-1 text-muted"></i>' +
                                    // Перевірка ACF для заголовка
                                    '<?php echo ( ! empty( $msg_no_orders_title ) ) ? '<h4 class="mt-3">' . esc_js( $msg_no_orders_title ) . '</h4>' : ''; ?>' +
                                    // Перевірка ACF для тексту
                                    '<?php echo ( ! empty( $msg_no_orders_text ) ) ? '<p class="text-muted">' . esc_js( $msg_no_orders_text ) . '</p>' : ''; ?>' +
                                    '<a href="<?php echo get_post_type_archive_link( "phone" ); ?>" class="btn btn-primary"><i class="bi bi-grid me-2"></i> Перейти до каталогу</a>' +
                                    '</div>';

                                // Замінюємо вміст card-body
                                $('.card .card-body').has('.table-responsive').html(emptyHtml);
                            }
                            // ... решта JS коду (order details, delete functionality etc.) ...
                            $(document).on('click', '.order-details-btn', function(){
                                var d = $(this).data('order');
                                currentOrderNumber = d.order_number;
                                $('#modalOrderNumber').text('#' + d.short_number);

                                var h = '<div class="order-info-grid">';
                                h += '<div class="order-info-item"><label>Дата</label><span>' + d.created_at + '</span></div>';
                                h += '<div class="order-info-item"><label>Статус</label><span class="badge ' + d.status_class + '">' + d.status_label + '</span></div>';
                                h += '<div class="order-info-item"><label>Оплата</label><span>' + d.payment_method + '</span></div>';
                                h += '<div class="order-info-item"><label>Доставка</label><span>' + d.delivery_method + '</span></div>';
                                if(d.delivery_city) h += '<div class="order-info-item"><label>Місто</label><span>' + d.delivery_city + '</span></div>';
                                if(d.delivery_warehouse) h += '<div class="order-info-item"><label>Адреса</label><span>' + d.delivery_warehouse + '</span></div>';
                                if(d.transaction_id) h += '<div class="order-info-item" style="grid-column:span 2"><label>ID транзакції</label><span style="font-size:12px">' + d.transaction_id + '</span></div>';
                                h += '</div>';

                                h += '<h6 class="mb-3 mt-4"><i class="bi bi-person"></i> Контакти</h6><div class="order-info-grid">';
                                h += '<div class="order-info-item"><label>Ім\'я та прізвище</label><span>' + d.customer.first_name + ' ' + d.customer.last_name + '</span></div>';
                                h += '<div class="order-info-item"><label>Телефон</label><span>' + d.customer.phone + '</span></div>';
                                h += '<div class="order-info-item" style="grid-column:span 2"><label>Email</label><span>' + d.customer.email + '</span></div></div>';

                                h += '<h6 class="mb-3 mt-4"><i class="bi bi-bag"></i> Товари</h6>';
                                h += '<table class="order-items-table"><thead><tr><th>Товар</th><th class="text-center">К-сть</th><th class="text-end">Ціна</th><th class="text-end">Сума</th></tr></thead><tbody>';
                                d.items.forEach(function(i){
                                    h += '<tr><td>' + (i.url ? '<a href="' + i.url + '" target="_blank">' + i.title + '</a>' : i.title) + '</td>';
                                    h += '<td class="text-center">' + i.quantity + '</td><td class="text-end">' + i.price + ' ₴</td><td class="text-end">' + i.subtotal + ' ₴</td></tr>';
                                });
                                h += '<tr><td colspan="3" class="text-end"><strong>Сума:</strong></td><td class="text-end">' + d.subtotal + ' ₴</td></tr>';
                                if(d.discount > 0) h += '<tr class="text-success"><td colspan="3" class="text-end">Знижка' + (d.promo_code ? ' (' + d.promo_code + ')' : '') + ':</td><td class="text-end">-' + d.discount_formatted + ' ₴</td></tr>';
                                h += '<tr class="order-total-row"><td colspan="3" class="text-end"><strong>ВСЬОГО:</strong></td><td class="text-end"><strong>' + d.total + ' ₴</strong></td></tr></tbody></table>';
                                if(d.comment) h += '<h6 class="mb-2 mt-4"><i class="bi bi-chat-dots"></i> Коментар</h6><p class="bg-light p-3 rounded">' + d.comment + '</p>';

                                $('#modalOrderBody').html(h);
                                $('#orderDetailsModal').addClass('show');
                            });

                            // Закрити модальне вікно деталей
                            function closeOrderModal() {
                                $('#orderDetailsModal').removeClass('show');
                            }

                            $('#closeOrderModal, #closeOrderModalBtn').on('click', closeOrderModal);
                            $('#orderDetailsModal').on('click', function(e) {
                                if($(e.target).attr('id') === 'orderDetailsModal') closeOrderModal();
                            });

                            // Відкрити підтвердження видалення одного замовлення
                            $('#deleteOrderFromModal').on('click', function() {
                                deleteMode = 'single';
                                $('#deleteConfirmText').text('Видалити замовлення #' + currentOrderNumber.slice(-8) + '?');
                                // Скидаємо стан кнопки
                                $('#confirmDeleteBtn').prop('disabled', false).html('<i class="bi bi-trash"></i> Видалити');
                                $('#deleteConfirmModal').removeClass('delete-all-mode').addClass('show');
                            });

                            // Відкрити підтвердження видалення всіх
                            $('#deleteAllOrdersBtn').on('click', function() {
                                deleteMode = 'all';
                                currentOrderNumber = null;
                                $('#deleteConfirmText').text('Видалити ВСІ замовлення?');
                                // Скидаємо стан кнопки
                                $('#confirmDeleteBtn').prop('disabled', false).html('<i class="bi bi-trash"></i> Видалити');
                                $('#deleteConfirmModal').addClass('delete-all-mode').addClass('show');
                            });

                            // Закрити модальне вікно підтвердження
                            function closeDeleteModal() {
                                $('#deleteConfirmModal').removeClass('show').removeClass('delete-all-mode');
                                // Скидаємо стан кнопки при закритті
                                $('#confirmDeleteBtn').prop('disabled', false).html('<i class="bi bi-trash"></i> Видалити');
                            }

                            $('#closeDeleteModal, #cancelDeleteBtn').on('click', closeDeleteModal);
                            $('#deleteConfirmModal').on('click', function(e) {
                                if($(e.target).attr('id') === 'deleteConfirmModal') closeDeleteModal();
                            });

                            // Підтвердити видалення
                            $('#confirmDeleteBtn').on('click', function() {
                                var $btn = $(this);
                                $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm"></span> Видалення...');

                                var ajaxData = {
                                    action: deleteMode === 'all' ? 'delete_all_orders' : 'delete_order',
                                    nonce: awesometheme_ajax.nonce
                                };

                                if (deleteMode === 'single' && currentOrderNumber) {
                                    ajaxData.order_number = currentOrderNumber;
                                }

                                $.ajax({
                                    url: awesometheme_ajax.ajax_url,
                                    type: 'POST',
                                    data: ajaxData,
                                    success: function(response) {
                                        if (response.success) {
                                            if (deleteMode === 'all') {
                                                showEmptyOrdersMessage();
                                                closeDeleteModal();
                                                // Ховаємо кнопку "Видалити всі"
                                                $('#deleteAllOrdersBtn').hide();
                                            } else {
                                                // Закриваємо модальні вікна
                                                closeDeleteModal();
                                                closeOrderModal();

                                                // Видаляємо рядок з таблиці
                                                var $row = $('tr[data-order-number="' + currentOrderNumber + '"]');
                                                $row.fadeOut(300, function() {
                                                    $(this).remove();
                                                    // Якщо більше немає замовлень - показуємо повідомлення
                                                    if ($('.table tbody tr').length === 0) {
                                                        showEmptyOrdersMessage();
                                                        // Ховаємо кнопку "Видалити всі"
                                                        $('#deleteAllOrdersBtn').hide();
                                                    }
                                                });

                                                currentOrderNumber = null;
                                            }
                                        } else {
                                            alert('Помилка: ' + (response.data || 'Невідома помилка'));
                                            $btn.prop('disabled', false).html('<i class="bi bi-trash"></i> Видалити');
                                        }
                                    },
                                    error: function(xhr, status, error) {
                                        console.error('AJAX Error:', status, error);
                                        alert('Помилка з\'єднання. Спробуйте ще раз.');
                                        $btn.prop('disabled', false).html('<i class="bi bi-trash"></i> Видалити');
                                    }
                                });
                            });

                            // Закриття по Escape
                            $(document).on('keydown', function(e) {
                                if (e.key === 'Escape') {
                                    closeOrderModal();
                                    closeDeleteModal();
                                }
                            });
                        });
                    </script>

                <?php elseif ( $active_tab === 'wishlist' ) : ?>
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">
                                <i class="bi bi-heart me-2"></i>
                                <?php if ( ! empty( $txt_wishlist ) ) echo esc_html( $txt_wishlist ); ?>
                            </h5>
                        </div>
                        <div class="card-body">
                            <?php
                            $wishlist = get_user_meta( $current_user->ID, 'wishlist', true );
                            if ( ! empty( $wishlist ) && is_array( $wishlist ) ) :
                                ?>
                                <style>
                                    .wishlist-card .wishlist-img-wrapper {
                                        height: 200px;
                                        overflow: hidden;
                                        display: flex;
                                        align-items: center;
                                        justify-content: center;
                                        background: linear-gradient(145deg, #e6eef8 0%, #d4e0f0 100%);
                                        border-bottom: 1px solid #e2e8f0;
                                    }
                                    .wishlist-card .wishlist-img-wrapper img {
                                        width: 100%;
                                        height: 100%;
                                        object-fit: contain;
                                        padding: 10px;
                                    }
                                    .wishlist-card .card-body {
                                        text-align: center;
                                    }
                                </style>
                                <div class="row g-3">
                                    <?php foreach ( $wishlist as $product_id ) :
                                        $product = get_post( $product_id );
                                        if ( $product ) :
                                            ?>
                                            <div class="col-md-4">
                                                <div class="card h-100 wishlist-card">
                                                    <div class="wishlist-img-wrapper">
                                                        <?php if ( has_post_thumbnail( $product_id ) ) : ?>
                                                            <img src="<?php echo get_the_post_thumbnail_url( $product_id, 'medium' ); ?>"
                                                                 alt="<?php echo esc_attr( $product->post_title ); ?>">
                                                        <?php else : ?>
                                                            <i class="bi bi-image text-muted" style="font-size: 4rem;"></i>
                                                        <?php endif; ?>
                                                    </div>
                                                    <div class="card-body">
                                                        <h6 class="card-title"><?php echo esc_html( $product->post_title ); ?></h6>
                                                        <a href="<?php echo get_permalink( $product_id ); ?>" class="btn btn-sm btn-outline-primary">
                                                            Переглянути
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        <?php endif; endforeach; ?>
                                </div>
                            <?php else : ?>
                                <div class="text-center py-5">
                                    <i class="bi bi-heart display-1 text-muted"></i>
                                    <?php if ( ! empty( $msg_wishlist_empty_title ) ) : ?>
                                        <h4 class="mt-3"><?php echo esc_html( $msg_wishlist_empty_title ); ?></h4>
                                    <?php endif; ?>

                                    <?php if ( ! empty( $msg_wishlist_empty_text ) ) : ?>
                                        <p class="text-muted"><?php echo esc_html( $msg_wishlist_empty_text ); ?></p>
                                    <?php endif; ?>

                                    <a href="<?php echo get_post_type_archive_link( 'phone' ); ?>" class="btn btn-primary">
                                        <i class="bi bi-grid me-2"></i> Перейти до каталогу
                                    </a>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>

                <?php elseif ( $active_tab === 'security' ) : ?>
                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">
                                <i class="bi bi-shield-lock me-2"></i>
                                <?php if ( ! empty( $txt_security ) ) echo esc_html( $txt_security ); ?>
                            </h5>
                        </div>
                        <div class="card-body">
                            <?php if ( $password_updated ) : ?>
                                <div class="alert alert-success alert-dismissible fade show">
                                    <i class="bi bi-check-circle me-2"></i> Пароль успішно змінено!
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <?php endif; ?>

                            <?php if ( $password_error ) : ?>
                                <div class="alert alert-danger alert-dismissible fade show">
                                    <i class="bi bi-exclamation-circle me-2"></i> <?php echo esc_html( $password_error ); ?>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <?php endif; ?>

                            <form method="POST" id="changePasswordForm">
                                <input type="hidden" name="password_action" value="change_password">
                                <?php wp_nonce_field( 'change_password_' . $current_user->ID, 'password_nonce' ); ?>

                                <div class="mb-3">
                                    <label for="currentPassword" class="form-label">Поточний пароль <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="currentPassword"
                                               name="current_password" placeholder="Введіть поточний пароль" required>
                                        <button class="btn btn-outline-secondary toggle-password" type="button" data-target="currentPassword">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="newPassword" class="form-label">Новий пароль <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="newPassword"
                                               name="new_password" placeholder="Введіть новий пароль" minlength="8" required>
                                        <button class="btn btn-outline-secondary toggle-password" type="button" data-target="newPassword">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                    </div>
                                    <div id="newPasswordStrength" class="mt-2">
                                        <div class="progress" style="height: 5px;">
                                            <div class="progress-bar" role="progressbar" style="width: 0%"></div>
                                        </div>
                                        <small class="text-muted">Мінімум 8 символів, одна велика літера та одна цифра</small>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="confirmPassword" class="form-label">Підтвердіть новий пароль <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="confirmPassword"
                                               name="confirm_password" placeholder="Повторіть новий пароль" minlength="8" required>
                                        <button class="btn btn-outline-secondary toggle-password" type="button" data-target="confirmPassword">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                    </div>
                                    <small id="passwordMatchStatus" class="text-muted"></small>
                                </div>

                                <button type="submit" class="btn btn-warning">
                                    <i class="bi bi-key me-2"></i> Змінити пароль
                                </button>
                            </form>

                            <script>
                                document.addEventListener('DOMContentLoaded', function() {
                                    // Перемикачі показу/приховування пароля
                                    document.querySelectorAll('.toggle-password').forEach(function(btn) {
                                        btn.addEventListener('click', function() {
                                            var targetId = this.getAttribute('data-target');
                                            var input = document.getElementById(targetId);
                                            var icon = this.querySelector('i');

                                            if (input.type === 'password') {
                                                input.type = 'text';
                                                icon.classList.remove('bi-eye');
                                                icon.classList.add('bi-eye-slash');
                                            } else {
                                                input.type = 'password';
                                                icon.classList.remove('bi-eye-slash');
                                                icon.classList.add('bi-eye');
                                            }
                                        });
                                    });

                                    // Перевірка сили пароля
                                    var newPasswordInput = document.getElementById('newPassword');
                                    if (newPasswordInput) {
                                        newPasswordInput.addEventListener('input', function() {
                                            var password = this.value;
                                            var progressBar = document.querySelector('#newPasswordStrength .progress-bar');
                                            var strength = 0;

                                            if (password.length >= 8) strength++;
                                            if (/[a-z]/.test(password)) strength++;
                                            if (/[A-Z]/.test(password)) strength++;
                                            if (/[0-9]/.test(password)) strength++;
                                            if (/[^a-zA-Z0-9]/.test(password)) strength++;

                                            var width = (strength / 5) * 100;
                                            progressBar.style.width = width + '%';

                                            progressBar.classList.remove('bg-danger', 'bg-warning', 'bg-info', 'bg-success');
                                            if (strength <= 2) {
                                                progressBar.classList.add('bg-danger');
                                            } else if (strength === 3) {
                                                progressBar.classList.add('bg-warning');
                                            } else if (strength === 4) {
                                                progressBar.classList.add('bg-info');
                                            } else {
                                                progressBar.classList.add('bg-success');
                                            }

                                            checkPasswordMatch();
                                        });
                                    }

                                    // Перевірка співпадіння паролів
                                    var confirmPasswordInput = document.getElementById('confirmPassword');
                                    if (confirmPasswordInput) {
                                        confirmPasswordInput.addEventListener('input', checkPasswordMatch);
                                    }

                                    function checkPasswordMatch() {
                                        var newPass = document.getElementById('newPassword').value;
                                        var confirmPass = document.getElementById('confirmPassword').value;
                                        var status = document.getElementById('passwordMatchStatus');

                                        if (confirmPass.length === 0) {
                                            status.textContent = '';
                                            status.className = 'text-muted';
                                        } else if (newPass === confirmPass) {
                                            status.textContent = '✓ Паролі співпадають';
                                            status.className = 'text-success';
                                        } else {
                                            status.textContent = '✗ Паролі не співпадають';
                                            status.className = 'text-danger';
                                        }
                                    }
                                });
                            </script>
                        </div>
                    </div>

                    <?php if ( ! current_user_can( 'administrator' ) ) : ?>
                    <div class="card shadow-sm border-danger">
                        <div class="card-header bg-danger text-white">
                            <h5 class="mb-0"><i class="bi bi-exclamation-triangle me-2"></i> Небезпечна зона</h5>
                        </div>
                        <div class="card-body">
                            <p class="text-muted">Видалення акаунту є незворотною дією. Всі ваші дані будуть втрачені.</p>

                            <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteAccountModal">
                                <i class="bi bi-trash me-2"></i> Видалити акаунт
                            </button>
                        </div>
                    </div>

                    <div class="modal fade" id="deleteAccountModal" tabindex="-1" aria-labelledby="deleteAccountModalLabel" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content">
                                <div class="modal-header bg-danger text-white">
                                    <h5 class="modal-title" id="deleteAccountModalLabel">Видалення акаунту</h5>
                                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>
                                <div class="modal-body">
                                    <p>Ви впевнені, що хочете видалити свій акаунт? Ця дія є незворотною!</p>
                                    <p class="text-danger fw-bold">Всі ваші дані, замовлення та список бажань будуть видалені назавжди.</p>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Скасувати</button>
                                    <form method="POST" class="d-inline">
                                        <input type="hidden" name="delete_action" value="delete_account">
                                        <?php wp_nonce_field( 'delete_account_' . $current_user->ID, 'delete_nonce' ); ?>
                                        <button type="submit" class="btn btn-danger">
                                            <i class="bi bi-trash me-2"></i> Так, видалити
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php endif; ?>

                <?php elseif ( $active_tab === 'admin' && current_user_can( 'administrator' ) ) : ?>
                    <div class="card shadow-sm">
                        <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
                            <h5 class="mb-0"><i class="bi bi-gear-fill me-2"></i> Адмін панель - Користувачі</h5>
                            <span class="badge bg-light text-dark">
                            <?php
                            $all_users = get_users( array( 'fields' => 'ID' ) );
                            echo count( $all_users );
                            ?> користувачів
                        </span>
                        </div>
                        <div class="card-body">
                            <?php
                            // Отримуємо всіх користувачів (сортування по ID від меншого до більшого)
                            $users = get_users( array(
                                    'orderby' => 'ID',
                                    'order'   => 'ASC',
                            ));

                            if ( ! empty( $users ) ) :
                                ?>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle" id="usersTable">
                                        <thead class="table-light">
                                        <tr>
                                            <th>№</th>
                                            <th>Користувач</th>
                                            <th>Email</th>
                                            <th>Роль</th>
                                            <th>Дата реєстрації</th>
                                            <th class="text-center">Дії</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <?php
                                        $user_number = 1;
                                        foreach ( $users as $user ) :
                                            $user_roles = $user->roles;
                                            $role_name = ! empty( $user_roles ) ? $user_roles[0] : 'Без ролі';
                                            $role_labels = array(
                                                    'administrator' => array( 'label' => 'Адміністратор', 'class' => 'bg-danger' ),
                                                    'editor'        => array( 'label' => 'Редактор', 'class' => 'bg-warning text-dark' ),
                                                    'author'        => array( 'label' => 'Автор', 'class' => 'bg-info' ),
                                                    'contributor'   => array( 'label' => 'Співавтор', 'class' => 'bg-secondary' ),
                                                    'subscriber'    => array( 'label' => 'Підписник', 'class' => 'bg-primary' ),
                                                    'customer'      => array( 'label' => 'Покупець', 'class' => 'bg-success' ),
                                            );
                                            $role_display = isset( $role_labels[ $role_name ] ) ? $role_labels[ $role_name ] : array( 'label' => $role_name, 'class' => 'bg-secondary' );
                                            $is_current_user = ( $user->ID === $current_user->ID );
                                            ?>
                                            <tr data-user-id="<?php echo $user->ID; ?>">
                                                <td><strong><?php echo $user_number; ?></strong></td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <?php echo get_avatar( $user->ID, 40, '', '', array( 'class' => 'rounded-circle me-2' ) ); ?>
                                                        <div>
                                                            <strong><?php echo esc_html( $user->display_name ); ?></strong>
                                                            <?php if ( $is_current_user ) : ?>
                                                                <span class="badge bg-info ms-1">Ви</span>
                                                            <?php endif; ?>
                                                            <br>
                                                            <small class="text-muted"><?php echo esc_html( $user->user_email ); ?></small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td><a href="mailto:<?php echo esc_attr( $user->user_email ); ?>"><?php echo esc_html( $user->user_email ); ?></a></td>
                                                <td><span class="badge <?php echo $role_display['class']; ?>"><?php echo $role_display['label']; ?></span></td>
                                                <td><?php echo date_i18n( 'd.m.Y', strtotime( $user->user_registered ) ); ?></td>
                                                <td class="text-center">
                                                    <?php if ( ! $is_current_user && $role_name !== 'administrator' ) : ?>
                                                        <button type="button" class="btn btn-sm btn-outline-danger delete-user-btn"
                                                                data-user-id="<?php echo $user->ID; ?>"
                                                                data-user-name="<?php echo esc_attr( $user->display_name ); ?>">
                                                            <i class="bi bi-trash"></i>
                                                        </button>
                                                    <?php elseif ( $is_current_user ) : ?>
                                                        <span class="text-muted">-</span>
                                                    <?php else : ?>
                                                        <span class="badge bg-secondary">Захищено</span>
                                                    <?php endif; ?>
                                                </td>
                                            </tr>
                                            <?php
                                            $user_number++;
                                        endforeach; ?>
                                        </tbody>
                                    </table>
                                </div>
                            <?php else : ?>
                                <div class="text-center py-5">
                                    <i class="bi bi-people display-1 text-muted"></i>
                                    <h4 class="mt-3">Користувачів не знайдено</h4>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>

                    <div class="modal fade" id="deleteUserModal" tabindex="-1" aria-hidden="true">
                        <div class="modal-dialog modal-dialog-centered">
                            <div class="modal-content">
                                <div class="modal-header bg-danger text-white">
                                    <h5 class="modal-title"><i class="bi bi-exclamation-triangle me-2"></i> Видалення користувача</h5>
                                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>
                                <div class="modal-body text-center py-4">
                                    <i class="bi bi-person-x display-1 text-danger mb-3"></i>
                                    <p class="mb-1">Ви впевнені, що хочете видалити користувача:</p>
                                    <p class="fw-bold fs-5" id="deleteUserName"></p>
                                    <p class="text-danger small">Ця дія є незворотною! Всі дані користувача будуть видалені.</p>
                                </div>
                                <div class="modal-footer justify-content-center">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Скасувати</button>
                                    <button type="button" class="btn btn-danger" id="confirmDeleteUserBtn">
                                        <i class="bi bi-trash me-1"></i> Видалити
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <style>
                        #deleteUserModal .modal-dialog {
                            margin-top: 20vh;
                            align-items: flex-start;
                        }
                        #deleteUserModal.modal {
                            padding-top: 0;
                        }
                    </style>

                    <script>
                        jQuery(document).ready(function($) {
                            var userIdToDelete = null;
                            var deleteUserModal = new bootstrap.Modal(document.getElementById('deleteUserModal'));

                            // Відкрити модальне вікно видалення
                            $('.delete-user-btn').on('click', function() {
                                userIdToDelete = $(this).data('user-id');
                                var userName = $(this).data('user-name');
                                $('#deleteUserName').text(userName);
                                deleteUserModal.show();
                            });

                            // Підтвердити видалення
                            $('#confirmDeleteUserBtn').on('click', function() {
                                if (!userIdToDelete) return;

                                var $btn = $(this);
                                $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm me-1"></span> Видалення...');

                                $.ajax({
                                    url: awesometheme_ajax.ajax_url,
                                    type: 'POST',
                                    data: {
                                        action: 'admin_delete_user',
                                        nonce: awesometheme_ajax.nonce,
                                        user_id: userIdToDelete
                                    },
                                    success: function(response) {
                                        if (response.success) {
                                            // Видаляємо рядок з таблиці
                                            $('tr[data-user-id="' + userIdToDelete + '"]').fadeOut(300, function() {
                                                $(this).remove();
                                                // Оновлюємо лічильник
                                                var count = $('#usersTable tbody tr').length;
                                                $('.badge.bg-light').text(count + ' користувачів');
                                            });
                                            deleteUserModal.hide();
                                        } else {
                                            alert('Помилка: ' + (response.data || 'Невідома помилка'));
                                        }
                                        $btn.prop('disabled', false).html('<i class="bi bi-trash me-1"></i> Видалити');
                                        userIdToDelete = null;
                                    },
                                    error: function() {
                                        alert('Помилка з\'єднання');
                                        $btn.prop('disabled', false).html('<i class="bi bi-trash me-1"></i> Видалити');
                                    }
                                });
                            });
                        });
                    </script>

                <?php endif; ?>
            </div>
        </div>
    </div>

    <style>
        .avatar-upload-wrapper {
            position: relative;
            display: inline-block;
        }

        .avatar-clickable {
            position: relative;
            display: block;
            cursor: pointer;
            border-radius: 50%;
            overflow: hidden;
        }

        .avatar-clickable:hover .avatar-overlay {
            opacity: 1;
        }

        .avatar-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: opacity 0.3s ease;
            border-radius: 50%;
        }

        .avatar-overlay i {
            color: white;
            font-size: 1.5rem;
        }

        .avatar-loading {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }
    </style>

    <script>
        jQuery(document).ready(function($) {
            // Завантаження аватара при виборі файлу
            $('#avatarUploadInput').on('change', function() {
                var file = this.files[0];
                if (!file) return;

                // Перевірка розміру (2MB)
                if (file.size > 2 * 1024 * 1024) {
                    $('#avatarMessage').html('<small class="text-danger">Файл занадто великий (макс. 2MB)</small>').show();
                    setTimeout(function() { $('#avatarMessage').fadeOut(); }, 3000);
                    return;
                }

                // Перевірка типу - дозволяємо всі формати зображень
                if (!file.type.match(/^image\//)) {
                    $('#avatarMessage').html('<small class="text-danger">Дозволені лише файли зображень</small>').show();
                    setTimeout(function() { $('#avatarMessage').fadeOut(); }, 3000);
                    return;
                }

                var formData = new FormData();
                formData.append('action', 'upload_avatar');
                formData.append('nonce', awesometheme_ajax.nonce);
                formData.append('avatar', file);

                // Показуємо спінер
                $('#avatarLoading').show();
                $('#avatarMessage').hide();

                $.ajax({
                    url: awesometheme_ajax.ajax_url,
                    type: 'POST',
                    data: formData,
                    processData: false,
                    contentType: false,
                    success: function(response) {
                        $('#avatarLoading').hide();
                        if (response.success) {
                            // Оновлюємо аватарку
                            $('#sidebarAvatar').attr('src', response.data.url);
                            $('#avatarMessage').html('<small class="text-success"><i class="bi bi-check-circle"></i> Фото оновлено!</small>').show();
                            setTimeout(function() { $('#avatarMessage').fadeOut(); }, 3000);
                        } else {
                            $('#avatarMessage').html('<small class="text-danger">' + response.data + '</small>').show();
                            setTimeout(function() { $('#avatarMessage').fadeOut(); }, 3000);
                        }
                    },
                    error: function() {
                        $('#avatarLoading').hide();
                        $('#avatarMessage').html('<small class="text-danger">Помилка з\'єднання</small>').show();
                        setTimeout(function() { $('#avatarMessage').fadeOut(); }, 3000);
                    }
                });

                // Очищаємо input
                $(this).val('');
            });
        });
    </script>


<?php get_footer(); ?>