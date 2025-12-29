<?php
/**
 * Template Name: Вхід / Реєстрація
 * Сторінка авторизації та реєстрації (Production Ready)
 */

// Якщо користувач вже авторизований - редирект на профіль
if ( is_user_logged_in() ) {
    $my_account_page = get_page_by_path( 'my-account' );
    if ( $my_account_page ) {
        wp_redirect( get_permalink( $my_account_page ) );
    } else {
        wp_redirect( home_url() );
    }
    exit;
}

get_header();

// Обробка форм
$login_error = '';
$register_error = '';
$register_success = '';

// Обробка входу
$login_result = awesometheme_process_login();
if ( $login_result['success'] ) {
    // Перевіряємо чи існує сторінка my-account
    $my_account_page = get_page_by_path( 'my-account' );
    if ( $my_account_page ) {
        wp_redirect( get_permalink( $my_account_page ) );
    } else {
        wp_redirect( home_url() );
    }
    exit;
} elseif ( ! empty( $login_result['error'] ) ) {
    $login_error = $login_result['error'];
}

// Обробка реєстрації
$register_result = awesometheme_process_registration();
if ( $register_result['success'] ) {
    // Перевіряємо чи існує сторінка my-account
    $my_account_page = get_page_by_path( 'my-account' );
    if ( $my_account_page ) {
        wp_redirect( get_permalink( $my_account_page ) . '?registered=1' );
    } else {
        // Якщо сторінки немає - редирект на головну
        wp_redirect( home_url( '/?registered=1' ) );
    }
    exit;
} elseif ( ! empty( $register_result['error'] ) ) {
    $register_error = $register_result['error'];
}

// === ACF: Отримання динамічних полів ===
// Якщо поле пусте, зміна буде false/empty string
$tab_login_label     = get_field('auth_tab_login_label');
$tab_register_label  = get_field('auth_tab_register_label');

$login_title         = get_field('auth_login_title');
$login_btn_text      = get_field('auth_login_btn_text');
$login_no_acc_text   = get_field('auth_no_account_text');
$login_to_reg_text   = get_field('auth_link_to_register_text');

$reg_title           = get_field('auth_register_title');
$reg_btn_text        = get_field('auth_register_btn_text');
$reg_has_acc_text    = get_field('auth_has_account_text');
$reg_to_login_text   = get_field('auth_link_to_login_text');
?>

    <div class="container py-5">

        <div class="row justify-content-center">
            <div class="col-lg-10">

                <ul class="nav nav-tabs nav-fill mb-4" id="authTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="login-tab" data-bs-toggle="tab"
                                data-bs-target="#login" type="button" role="tab">
                            <i class="bi bi-box-arrow-in-right me-2"></i>
                            <?php if ( ! empty($tab_login_label) ) echo esc_html($tab_login_label); ?>
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="register-tab" data-bs-toggle="tab"
                                data-bs-target="#register" type="button" role="tab">
                            <i class="bi bi-person-plus me-2"></i>
                            <?php if ( ! empty($tab_register_label) ) echo esc_html($tab_register_label); ?>
                        </button>
                    </li>
                </ul>

                <div class="tab-content" id="authTabsContent">
                    <div class="tab-pane fade show active" id="login" role="tabpanel">
                        <div class="row justify-content-center">
                            <div class="col-md-6">
                                <div class="card shadow-sm">
                                    <div class="card-body p-4">

                                        <?php if ( ! empty($login_title) ) : ?>
                                            <h3 class="text-center mb-4"><?php echo esc_html($login_title); ?></h3>
                                        <?php endif; ?>

                                        <?php if ( $login_error ) : ?>
                                            <div class="alert alert-danger">
                                                <i class="bi bi-exclamation-circle me-2"></i><?php echo esc_html( $login_error ); ?>
                                            </div>
                                        <?php endif; ?>

                                        <form method="POST" id="loginForm">
                                            <input type="hidden" name="action" value="login">
                                            <?php wp_nonce_field( 'awesometheme_login', 'login_nonce' ); ?>

                                            <div class="mb-3">
                                                <label for="loginEmail" class="form-label">Email</label>
                                                <div class="input-group">
                                                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                                    <input type="email" class="form-control" id="loginEmail"
                                                           name="login_email" placeholder="your@email.com" required>
                                                </div>
                                            </div>

                                            <div class="mb-3">
                                                <label for="loginPassword" class="form-label">Пароль</label>
                                                <div class="input-group">
                                                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                                    <input type="password" class="form-control" id="loginPassword"
                                                           name="login_password" placeholder="••••••••" required>
                                                    <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('loginPassword', this)">
                                                        <i class="bi bi-eye"></i>
                                                    </button>
                                                </div>
                                            </div>

                                            <div class="mb-3 form-check">
                                                <input type="checkbox" class="form-check-input" id="remember" name="remember">
                                                <label class="form-check-label" for="remember">Запам'ятати мене</label>
                                            </div>

                                            <?php if ( ! empty($login_btn_text) ) : ?>
                                                <button type="submit" class="btn btn-primary w-100 btn-lg">
                                                    <i class="bi bi-box-arrow-in-right me-2"></i><?php echo esc_html($login_btn_text); ?>
                                                </button>
                                            <?php endif; ?>
                                        </form>


                                        <?php if ( ! empty($login_no_acc_text) || ! empty($login_to_reg_text) ) : ?>
                                            <hr class="my-4">
                                            <p class="text-center text-muted mb-0">
                                                <?php if ( ! empty($login_no_acc_text) ) echo esc_html($login_no_acc_text) . ' '; ?>

                                                <?php if ( ! empty($login_to_reg_text) ) : ?>
                                                    <a href="#" onclick="switchToTab('register'); return false;" class="text-decoration-none fw-bold">
                                                        <?php echo esc_html($login_to_reg_text); ?>
                                                    </a>
                                                <?php endif; ?>
                                            </p>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="tab-pane fade" id="register" role="tabpanel">
                        <div class="row justify-content-center">
                            <div class="col-md-8">
                                <div class="card shadow-sm">
                                    <div class="card-body p-4">

                                        <?php if ( ! empty($reg_title) ) : ?>
                                            <h3 class="text-center mb-4"><?php echo esc_html($reg_title); ?></h3>
                                        <?php endif; ?>

                                        <?php if ( $register_error ) : ?>
                                            <div class="alert alert-danger">
                                                <i class="bi bi-exclamation-circle me-2"></i><?php echo esc_html( $register_error ); ?>
                                            </div>
                                        <?php endif; ?>

                                        <form method="POST" id="registerForm" autocomplete="off">
                                            <input type="hidden" name="action" value="register">
                                            <?php wp_nonce_field( 'awesometheme_register', 'register_nonce' ); ?>

                                            <div style="position: absolute; left: -9999px;">
                                                <label for="website_url">Не заповнюйте це поле</label>
                                                <input type="text" name="website_url" id="website_url" tabindex="-1" autocomplete="off">
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label for="registerFirstName" class="form-label">Ім'я <span class="text-danger">*</span></label>
                                                    <div class="input-group">
                                                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                                                        <input type="text" class="form-control" id="registerFirstName"
                                                               name="register_first_name" placeholder="Ваше ім'я"
                                                               maxlength="20" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                                               title="Тільки літери, апостроф та дефіс"
                                                               autocomplete="off" required>
                                                        <div class="invalid-feedback">Введіть коректне ім'я (тільки літери)</div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label for="registerLastName" class="form-label">Прізвище <span class="text-danger">*</span></label>
                                                    <div class="input-group">
                                                        <span class="input-group-text"><i class="bi bi-person"></i></span>
                                                        <input type="text" class="form-control" id="registerLastName"
                                                               name="register_last_name" placeholder="Ваше прізвище"
                                                               maxlength="20" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                                               title="Тільки літери, апостроф та дефіс"
                                                               autocomplete="off" required>
                                                        <div class="invalid-feedback">Введіть коректне прізвище (тільки літери)</div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="mb-3">
                                                <label for="registerEmail" class="form-label">Email <span class="text-danger">*</span></label>
                                                <div class="input-group">
                                                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                                    <input type="email" class="form-control" id="registerEmail"
                                                           name="register_email" placeholder="example@gmail.com"
                                                           autocomplete="off" required>
                                                    <div class="invalid-feedback">Email повинен закінчуватися на @gmail.com</div>
                                                </div>
                                                <small class="text-muted">Тільки Gmail (example@gmail.com)</small>
                                            </div>


                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label for="registerPassword" class="form-label">Пароль <span class="text-danger">*</span></label>
                                                    <div class="input-group">
                                                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                                        <input type="password" class="form-control" id="registerPassword"
                                                               name="register_password" placeholder="••••••••" minlength="8"
                                                               autocomplete="new-password" required>
                                                        <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('registerPassword', this)">
                                                            <i class="bi bi-eye"></i>
                                                        </button>
                                                    </div>
                                                    <div id="passwordStrength" class="mt-2">
                                                        <div class="progress" style="height: 5px;">
                                                            <div class="progress-bar" role="progressbar" style="width: 0%"></div>
                                                        </div>
                                                        <small class="text-muted">Мінімум 8 символів, велика літера та цифра</small>
                                                    </div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label for="registerPasswordConfirm" class="form-label">Підтвердіть пароль <span class="text-danger">*</span></label>
                                                    <div class="input-group">
                                                        <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
                                                        <input type="password" class="form-control" id="registerPasswordConfirm"
                                                               name="register_password_confirm" placeholder="••••••••" minlength="8"
                                                               autocomplete="new-password" required>
                                                    </div>
                                                    <small id="passwordMatch" class="text-muted"></small>
                                                </div>
                                            </div>

                                            <div class="mb-3 form-check">
                                                <input type="checkbox" class="form-check-input" id="agreeTerms" name="agree_terms" required>
                                                <label class="form-check-label" for="agreeTerms">
                                                    Я погоджуюсь з <a href="<?php
                                                    $privacy_page = get_page_by_path( 'privacy' );
                                                    echo $privacy_page ? get_permalink( $privacy_page ) : home_url( '/privacy/' );
                                                    ?>" target="_blank">політикою конфіденційності</a> <span class="text-danger">*</span>
                                                </label>
                                            </div>

                                            <?php if ( ! empty($reg_btn_text) ) : ?>
                                                <button type="submit" class="btn btn-success w-100 btn-lg" id="registerBtn">
                                                    <i class="bi bi-person-plus me-2"></i><?php echo esc_html($reg_btn_text); ?>
                                                </button>
                                            <?php endif; ?>
                                        </form>

                                        <?php if ( ! empty($reg_has_acc_text) || ! empty($reg_to_login_text) ) : ?>
                                            <hr class="my-4">
                                            <p class="text-center text-muted mb-0">
                                                <?php if ( ! empty($reg_has_acc_text) ) echo esc_html($reg_has_acc_text) . ' '; ?>

                                                <?php if ( ! empty($reg_to_login_text) ) : ?>
                                                    <a href="#" onclick="switchToTab('login'); return false;" class="text-decoration-none fw-bold">
                                                        <?php echo esc_html($reg_to_login_text); ?>
                                                    </a>
                                                <?php endif; ?>
                                            </p>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script>
        // Функція для перемикання вкладок
        function switchToTab(tabName) {
            const tabButton = document.getElementById(tabName + '-tab');
            if (tabButton && typeof bootstrap !== 'undefined' && bootstrap.Tab) {
                const tab = new bootstrap.Tab(tabButton);
                tab.show();
                // Прокручуємо до форми
                setTimeout(function() {
                    tabButton.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }, 100);
            }
        }

        // Функція для обробки хешу
        function handleHash() {
            const hash = window.location.hash;
            if (hash === '#register') {
                switchToTab('register');
            } else if (hash === '#login') {
                switchToTab('login');
            }
        }

        // Перевіряємо хеш при завантаженні сторінки - чекаємо поки Bootstrap буде готовий
        window.addEventListener('load', function() {
            // Невелика затримка для повної ініціалізації Bootstrap
            setTimeout(function() {
                handleHash();
            }, 50);
        });

        // Обробляємо зміну хешу (коли користувач вже на сторінці і натискає посилання)
        window.addEventListener('hashchange', function() {
            handleHash();
        });

        // Показати/сховати пароль
        function togglePassword(inputId, btn) {
            const input = document.getElementById(inputId);
            const icon = btn.querySelector('i');

            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }

        // Перевірка сили пароля
        document.getElementById('registerPassword')?.addEventListener('input', function() {
            const password = this.value;
            const progressBar = document.querySelector('#passwordStrength .progress-bar');
            let strength = 0;

            if (password.length >= 8) strength++;
            if (/[a-z]/.test(password)) strength++;
            if (/[A-Z]/.test(password)) strength++;
            if (/[0-9]/.test(password)) strength++;
            if (/[^a-zA-Z0-9]/.test(password)) strength++;

            const percent = (strength / 5) * 100;
            progressBar.style.width = percent + '%';

            progressBar.classList.remove('bg-danger', 'bg-warning', 'bg-success');
            if (strength <= 2) {
                progressBar.classList.add('bg-danger');
            } else if (strength <= 3) {
                progressBar.classList.add('bg-warning');
            } else {
                progressBar.classList.add('bg-success');
            }
        });

        // Перевірка збігу паролів
        document.getElementById('registerPasswordConfirm')?.addEventListener('input', function() {
            const password = document.getElementById('registerPassword').value;
            const confirm = this.value;
            const feedback = document.getElementById('passwordMatch');

            if (confirm.length > 0) {
                if (password === confirm) {
                    feedback.innerHTML = '<span class="text-success"><i class="bi bi-check-circle"></i> Паролі співпадають</span>';
                    this.classList.remove('is-invalid');
                    this.classList.add('is-valid');
                } else {
                    feedback.innerHTML = '<span class="text-danger"><i class="bi bi-x-circle"></i> Паролі не співпадають</span>';
                    this.classList.remove('is-valid');
                    this.classList.add('is-invalid');
                }
            } else {
                feedback.innerHTML = '';
                this.classList.remove('is-valid', 'is-invalid');
            }
        });

        // Валідація імені - видаляємо заборонені символи при вводі
        document.getElementById('registerFirstName')?.addEventListener('input', function() {
            // Видаляємо все крім літер, апострофа, дефіса та пробілу
            this.value = this.value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
            validateNameField(this);
        });

        // Валідація прізвища - видаляємо заборонені символи при вводі
        document.getElementById('registerLastName')?.addEventListener('input', function() {
            // Видаляємо все крім літер, апострофа, дефіса та пробілу
            this.value = this.value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
            validateNameField(this);
        });

        // Валідація email при введенні - перевіряємо на @gmail.com
        document.getElementById('registerEmail')?.addEventListener('input', function() {
            const email = this.value.trim();
            const gmailRegex = /^[a-zA-Z0-9._%+-]+@gmail\.com$/i;

            this.classList.remove('is-valid', 'is-invalid');

            if (email.length > 0) {
                if (gmailRegex.test(email)) {
                    this.classList.add('is-valid');
                } else {
                    this.classList.add('is-invalid');
                }
            }
        });

        // Функція валідації поля імені/прізвища
        function validateNameField(input) {
            const value = input.value.trim();

            input.classList.remove('is-valid', 'is-invalid');

            if (value.length === 0) {
                return false;
            }

            if (value.length < 2) {
                input.classList.add('is-invalid');
                return false;
            }

            if (!/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(value)) {
                input.classList.add('is-invalid');
                return false;
            }

            input.classList.add('is-valid');
            return true;
        }

        // Валідація форми реєстрації перед відправкою
        document.getElementById('registerForm')?.addEventListener('submit', function(e) {
            let isValid = true;

            // Перевіряємо ім'я
            const firstName = document.getElementById('registerFirstName');
            const firstNameValue = firstName.value.trim();
            if (firstNameValue.length < 2 || !/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(firstNameValue)) {
                firstName.classList.add('is-invalid');
                isValid = false;
            } else {
                firstName.classList.remove('is-invalid');
                firstName.classList.add('is-valid');
            }

            // Перевіряємо прізвище (обов'язкове)
            const lastName = document.getElementById('registerLastName');
            const lastNameValue = lastName.value.trim();
            if (lastNameValue.length < 2 || !/^[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+$/.test(lastNameValue)) {
                lastName.classList.add('is-invalid');
                isValid = false;
            } else {
                lastName.classList.remove('is-invalid');
                lastName.classList.add('is-valid');
            }

            // Перевіряємо email
            const email = document.getElementById('registerEmail');
            const emailValue = email.value.trim();
            const gmailRegex = /^[a-zA-Z0-9._%+-]+@gmail\.com$/i;
            if (!gmailRegex.test(emailValue)) {
                email.classList.add('is-invalid');
                isValid = false;
            } else {
                email.classList.remove('is-invalid');
                email.classList.add('is-valid');
            }


            // Перевіряємо пароль
            const password = document.getElementById('registerPassword');
            if (password.value.length < 8) {
                password.classList.add('is-invalid');
                isValid = false;
            } else {
                password.classList.remove('is-invalid');
                password.classList.add('is-valid');
            }

            // Перевіряємо підтвердження пароля
            const passwordConfirm = document.getElementById('registerPasswordConfirm');
            if (passwordConfirm.value !== password.value || passwordConfirm.value.length < 8) {
                passwordConfirm.classList.add('is-invalid');
                isValid = false;
            } else {
                passwordConfirm.classList.remove('is-invalid');
                passwordConfirm.classList.add('is-valid');
            }

            // Перевіряємо галочку згоди
            const agreeTerms = document.getElementById('agreeTerms');
            if (!agreeTerms.checked) {
                agreeTerms.classList.add('is-invalid');
                isValid = false;
            } else {
                agreeTerms.classList.remove('is-invalid');
            }

            if (!isValid) {
                e.preventDefault();
                // Прокручуємо до першої помилки
                const firstError = document.querySelector('.is-invalid');
                if (firstError) {
                    firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    firstError.focus();
                }
            }
        });

        // Прибираємо is-invalid при введенні
        document.querySelectorAll('#registerForm input').forEach(function(input) {
            input.addEventListener('input', function() {
                if (this.type !== 'checkbox') {
                    this.classList.remove('is-invalid');
                }
            });
        });

        document.getElementById('agreeTerms')?.addEventListener('change', function() {
            this.classList.remove('is-invalid');
        });
    </script>

<?php get_footer(); ?>