<?php
/**
 * Template Name: Контакти
 * Сторінка контактів (ACF Version)
 */

get_header();

// --- Отримання полів ACF ---
// Специфічні для цієї сторінки
$c_title    = get_field('contacts_title');
$c_subtitle = get_field('contacts_subtitle');
$c_address  = get_field('contacts_address');
$c_schedule = get_field('contacts_schedule');
$map_code   = get_field('contacts_map_code');

// Глобальні (з налаштувань теми), щоб не дублювати введення
$global_phone = get_field('phone_main', 'option');
$global_email = get_field('email_main', 'option');

// --- Обробка форми (Залишаємо PHP логіку без змін) ---
$message_sent = false;
$form_error = '';

if ( isset( $_POST['contact_submit'] ) ) {
    $name = sanitize_text_field( $_POST['contact_name'] );
    $email = sanitize_email( $_POST['contact_email'] );
    $phone = sanitize_text_field( $_POST['contact_phone'] );
    $subject = sanitize_text_field( $_POST['contact_subject'] );
    $message = sanitize_textarea_field( $_POST['contact_message'] );

    if ( empty( $name ) || empty( $email ) || empty( $message ) ) {
        $form_error = "Будь ласка, заповніть всі обов'язкові поля";
    } elseif ( ! preg_match( '/@gmail\.com$/i', $email ) ) {
        $form_error = "Email повинен закінчуватися на @gmail.com";
    } else {
        // Тут логіка відправки листа (закоментовано для демо)
        $message_sent = true;
    }
}
?>

    <div class="container py-5">

        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<?php echo home_url(); ?>">Головна</a></li>
                <li class="breadcrumb-item active" aria-current="page"><?php the_title(); ?></li>
            </ol>
        </nav>

        <h1 class="h2 fw-bold mb-4 text-center">
            <?php echo $c_title ? esc_html($c_title) : "Зв'яжіться з нами"; ?>
        </h1>

        <?php if($c_subtitle): ?>
            <p class="text-center text-muted mb-5">
                <?php echo esc_html($c_subtitle); ?>
            </p>
        <?php endif; ?>

        <div class="row">
            <div class="col-lg-4 mb-4">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body p-4">
                        <h5 class="fw-bold mb-4"><i class="bi bi-info-circle text-primary"></i> Контактна інформація</h5>

                        <?php if($c_address): ?>
                            <div class="d-flex mb-4">
                                <div class="flex-shrink-0">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                                         style="width: 50px; height: 50px;">
                                        <i class="bi bi-geo-alt"></i>
                                    </div>
                                </div>
                                <div class="ms-3">
                                    <h6 class="fw-bold mb-1">Адреса</h6>
                                    <p class="text-muted mb-0"><?php echo esc_html($c_address); ?></p>
                                </div>
                            </div>
                        <?php endif; ?>

                        <?php if($global_phone): ?>
                            <div class="d-flex mb-4">
                                <div class="flex-shrink-0">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                                         style="width: 50px; height: 50px;">
                                        <i class="bi bi-telephone"></i>
                                    </div>
                                </div>
                                <div class="ms-3">
                                    <h6 class="fw-bold mb-1">Телефон</h6>
                                    <p class="text-muted mb-0">
                                        <a href="tel:<?php echo preg_replace('/[^0-9+]/', '', $global_phone); ?>" class="text-decoration-none">
                                            <?php echo esc_html($global_phone); ?>
                                        </a>
                                    </p>
                                </div>
                            </div>
                        <?php endif; ?>

                        <?php if($global_email): ?>
                            <div class="d-flex mb-4">
                                <div class="flex-shrink-0">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                                         style="width: 50px; height: 50px;">
                                        <i class="bi bi-envelope"></i>
                                    </div>
                                </div>
                                <div class="ms-3">
                                    <h6 class="fw-bold mb-1">Email</h6>
                                    <p class="text-muted mb-0">
                                        <a href="mailto:<?php echo esc_attr($global_email); ?>" class="text-decoration-none">
                                            <?php echo esc_html($global_email); ?>
                                        </a>
                                    </p>
                                </div>
                            </div>
                        <?php endif; ?>

                        <?php if($c_schedule): ?>
                            <div class="d-flex">
                                <div class="flex-shrink-0">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                                         style="width: 50px; height: 50px;">
                                        <i class="bi bi-clock"></i>
                                    </div>
                                </div>
                                <div class="ms-3">
                                    <h6 class="fw-bold mb-1">Графік роботи</h6>
                                    <p class="text-muted mb-0">
                                        <?php echo esc_html($c_schedule); ?>
                                    </p>
                                </div>
                            </div>
                        <?php endif; ?>

                        <hr class="my-4">

                        <?php if( have_rows('contacts_socials') ): ?>
                            <h6 class="fw-bold mb-3">Ми в соціальних мережах</h6>
                            <div class="d-flex gap-2">
                                <?php while( have_rows('contacts_socials') ): the_row();
                                    $icon = get_sub_field('soc_icon');
                                    $url = get_sub_field('soc_url');
                                    ?>
                                    <a href="<?php echo esc_url($url); ?>" target="_blank" class="btn btn-outline-primary">
                                        <i class="bi <?php echo esc_attr($icon); ?>"></i>
                                    </a>
                                <?php endwhile; ?>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h5 class="fw-bold mb-4"><i class="bi bi-chat-dots text-primary"></i> Напишіть нам</h5>

                        <?php if ( $message_sent ) : ?>
                            <div class="alert alert-success">
                                <i class="bi bi-check-circle"></i> Дякуємо! Ваше повідомлення успішно надіслано. Ми зв'яжемося з вами найближчим часом.
                            </div>
                        <?php endif; ?>

                        <?php if ( $form_error ) : ?>
                            <div class="alert alert-danger">
                                <i class="bi bi-exclamation-circle"></i> <?php echo esc_html( $form_error ); ?>
                            </div>
                        <?php endif; ?>

                        <form method="POST" id="contactForm" novalidate>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="contactName" class="form-label">Ваше ім'я <span class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="contactName" name="contact_name"
                                           maxlength="50" pattern="[А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]+"
                                           title="Тільки літери, апостроф та дефіс" required>
                                    <div class="invalid-feedback">Введіть коректне ім'я (тільки літери, 2-50 символів)</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="contactEmail" class="form-label">Email <span class="text-danger">*</span></label>
                                    <input type="email" class="form-control" id="contactEmail" name="contact_email"
                                           maxlength="100" required placeholder="example@gmail.com">
                                    <div class="invalid-feedback">Email повинен закінчуватися на @gmail.com</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="contactPhone" class="form-label">Телефон</label>
                                    <input type="tel" class="form-control" id="contactPhone" name="contact_phone"
                                           placeholder="+380 (XX) XXX-XX-XX" maxlength="19">
                                    <div class="invalid-feedback">Введіть коректний номер телефону</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="contactSubject" class="form-label">Тема</label>
                                    <select class="form-select" id="contactSubject" name="contact_subject">
                                        <option value="general">Загальне питання</option>
                                        <option value="order">Питання по замовленню</option>
                                        <option value="warranty">Гарантія/Повернення</option>
                                        <option value="cooperation">Співпраця</option>
                                        <option value="other">Інше</option>
                                    </select>
                                </div>
                                <div class="col-12">
                                    <label for="contactMessage" class="form-label">Повідомлення <span class="text-danger">*</span></label>
                                    <textarea class="form-control" id="contactMessage" name="contact_message"
                                              rows="5" minlength="10" maxlength="2000" required></textarea>
                                    <div class="invalid-feedback">Введіть повідомлення (мінімум 10 символів)</div>
                                    <small class="text-muted"><span id="messageCharCount">0</span>/2000 символів</small>
                                </div>
                                <div class="col-12">
                                    <button type="submit" name="contact_submit" class="btn btn-primary btn-lg" id="submitBtn">
                                        <i class="bi bi-send"></i> Надіслати повідомлення
                                    </button>
                                </div>

                                <div class="col-12">
                                    <div class="alert alert-success d-none" id="successMessage">
                                        <i class="bi bi-check-circle"></i> Дякуємо! Ваше повідомлення успішно надіслано. Ми зв'яжемося з вами найближчим часом.
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <?php if($map_code): ?>
            <div class="mt-5">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-0">
                        <div class="ratio ratio-21x9">
                            <?php echo $map_code; // Виводимо чистий HTML (iframe), тому без esc_html ?>
                        </div>
                    </div>
                </div>
            </div>
        <?php endif; ?>

    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.getElementById('contactForm');
            const nameInput = document.getElementById('contactName');
            const emailInput = document.getElementById('contactEmail');
            const phoneInput = document.getElementById('contactPhone');
            const messageInput = document.getElementById('contactMessage');
            const charCount = document.getElementById('messageCharCount');
            const submitBtn = document.getElementById('submitBtn');
            const successMessage = document.getElementById('successMessage');

            // Функція перевірки email
            function isValidEmail(email) {
                const gmailRegex = /^[a-zA-Z0-9._%+-]+@gmail\.com$/i;
                return gmailRegex.test(email);
            }

            messageInput.addEventListener('input', function() {
                charCount.textContent = this.value.length;
            });

            nameInput.addEventListener('input', function() {
                let value = this.value.replace(/[^А-Яа-яЇїІіЄєҐґA-Za-z'\-\s]/g, '');
                if (value.length > 50) value = value.substring(0, 50);
                this.value = value;
                validateField(this, value.length >= 2);
            });

            emailInput.addEventListener('input', function() {
                validateField(this, isValidEmail(this.value));
            });

            emailInput.addEventListener('blur', function() {
                if (this.value) {
                    validateField(this, isValidEmail(this.value));
                }
            });

            phoneInput.addEventListener('focus', function() {
                if (!this.value) this.value = '+380 ';
            });

            phoneInput.addEventListener('input', function() {
                let value = this.value.replace(/[^\d+]/g, '');
                if (!value.startsWith('+380')) {
                    value = '+380' + value.replace(/^\+?3?8?0?/, '');
                }
                let formatted = '+380';
                const numbers = value.substring(4);
                if (numbers.length > 0) formatted += ' (' + numbers.substring(0, 2);
                if (numbers.length >= 2) formatted += ')';
                if (numbers.length > 2) formatted += ' ' + numbers.substring(2, 5);
                if (numbers.length > 5) formatted += '-' + numbers.substring(5, 7);
                if (numbers.length > 7) formatted += '-' + numbers.substring(7, 9);
                this.value = formatted;
                if (this.value.length > 5) {
                    const isValid = this.value.length === 19;
                    validateField(this, isValid || this.value === '+380 ');
                }
            });

            phoneInput.addEventListener('blur', function() {
                if (this.value === '+380 ' || this.value === '+380') {
                    this.value = '';
                    this.classList.remove('is-valid', 'is-invalid');
                }
            });

            messageInput.addEventListener('input', function() {
                validateField(this, this.value.length >= 10);
            });

            function validateField(field, isValid) {
                if (field.value.length === 0 && !field.required) {
                    field.classList.remove('is-valid', 'is-invalid');
                    return;
                }
                field.classList.remove('is-valid', 'is-invalid');
                field.classList.add(isValid ? 'is-valid' : 'is-invalid');
            }

            form.addEventListener('submit', function(e) {
                let isValid = true;
                if (nameInput.value.length < 2) {
                    nameInput.classList.add('is-invalid');
                    isValid = false;
                }
                if (!isValidEmail(emailInput.value)) {
                    emailInput.classList.add('is-invalid');
                    isValid = false;
                }
                if (phoneInput.value && phoneInput.value !== '+380 ' && phoneInput.value.length !== 19) {
                    phoneInput.classList.add('is-invalid');
                    isValid = false;
                }
                if (messageInput.value.length < 10) {
                    messageInput.classList.add('is-invalid');
                    isValid = false;
                }

                if (!isValid) {
                    e.preventDefault();
                    const firstInvalid = form.querySelector('.is-invalid');
                    if (firstInvalid) {
                        firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        firstInvalid.focus();
                    }
                } else {
                    submitBtn.disabled = true;
                    submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Надсилання...';
                    // Для демо
                    e.preventDefault();
                    setTimeout(function() {
                        successMessage.classList.remove('d-none');
                        submitBtn.innerHTML = '<i class="bi bi-check-circle"></i> Надіслано!';
                        submitBtn.classList.remove('btn-primary');
                        submitBtn.classList.add('btn-success');
                        nameInput.value = '';
                        emailInput.value = '';
                        phoneInput.value = '';
                        messageInput.value = '';
                        charCount.textContent = '0';
                        form.querySelectorAll('.is-valid, .is-invalid').forEach(function(el) {
                            el.classList.remove('is-valid', 'is-invalid');
                        });
                        successMessage.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        setTimeout(function() {
                            submitBtn.disabled = false;
                            submitBtn.innerHTML = '<i class="bi bi-send"></i> Надіслати повідомлення';
                            submitBtn.classList.remove('btn-success');
                            submitBtn.classList.add('btn-primary');
                            successMessage.classList.add('d-none');
                        }, 3000);
                    }, 1000);
                }
            });
        });
    </script>

<?php get_footer(); ?>