/**
 * Main JavaScript for Awesome Theme
 */

(function($) {
    'use strict';

    // =====================================================
    // Document Ready
    // =====================================================
    $(document).ready(function() {
        initPageLoader();
        initScrollAnimations();
        initNavbarScroll();
        initAddToCart();
        initWishlist();
        initCartPage();
        initProductGallery();
        initBackToTop();
        initQuantityButtons();
        initSmoothHover();
        initAuthTabs();
    });

    // =====================================================
    // Page Loader
    // =====================================================
    function initPageLoader() {
        // Add page-loaded class to body for initial animations
        setTimeout(function() {
            $('body').addClass('page-loaded');
            $('.page-loader').addClass('hidden');
        }, 300);

        // Remove loader completely after animation
        setTimeout(function() {
            $('.page-loader').remove();
        }, 800);
    }

    // =====================================================
    // Scroll Animations (Intersection Observer)
    // =====================================================
    function initScrollAnimations() {
        // Add animation classes to elements
        addAnimationClasses();

        // Check if IntersectionObserver is supported
        if ('IntersectionObserver' in window) {
            var observer = new IntersectionObserver(function(entries) {
                entries.forEach(function(entry) {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('visible');
                        // Optional: unobserve after animation
                        // observer.unobserve(entry.target);
                    }
                });
            }, {
                root: null,
                rootMargin: '0px 0px -50px 0px',
                threshold: 0.1
            });

            // Observe all animated elements
            document.querySelectorAll('.fade-in-up, .fade-in-left, .fade-in-right, .fade-in, .scale-in').forEach(function(el) {
                observer.observe(el);
            });
        } else {
            // Fallback for older browsers
            $('.fade-in-up, .fade-in-left, .fade-in-right, .fade-in, .scale-in').addClass('visible');
        }
    }

    function addAnimationClasses() {
        // Section headers
        $('section h2, .container > h1, .container > h2').addClass('fade-in-up');

        // Cards with stagger effect
        $('.row .col-6, .row .col-md-3, .row .col-md-4, .row .col-lg-3').each(function(index) {
            var delay = (index % 4) + 1;
            $(this).addClass('fade-in-up delay-' + delay);
        });

        // Hero content
        $('.bg-primary .col-lg-6:first-child').addClass('fade-in-left');
        $('.bg-primary .col-lg-6:last-child').addClass('fade-in-right');

        // Statistics cards
        $('.card .display-4').closest('.col-6, .col-md-3').addClass('scale-in');

        // Sidebar
        $('.col-lg-3 .widget, .col-lg-3 .card').addClass('fade-in-left');

        // Product grid
        $('.phone-card').addClass('fade-in-up');

        // About page sections
        $('.mb-5 > .row').addClass('fade-in-up');

        // Forms
        $('form.card, .card.shadow-sm').addClass('fade-in-up');
    }

    // =====================================================
    // Navbar Scroll Effect
    // =====================================================
    function initNavbarScroll() {
        var $navbar = $('.navbar');

        $(window).on('scroll', function() {
            if ($(this).scrollTop() > 50) {
                $navbar.addClass('scrolled');
            } else {
                $navbar.removeClass('scrolled');
            }
        });

        // Check on load
        if ($(window).scrollTop() > 50) {
            $navbar.addClass('scrolled');
        }
    }

    // =====================================================
    // Smooth Hover Effects
    // =====================================================
    function initSmoothHover() {
        // Card hover with 3D effect
        $('.card').on('mouseenter', function(e) {
            $(this).css('transform', 'translateY(-8px)');
        }).on('mouseleave', function(e) {
            $(this).css('transform', 'translateY(0)');
        });

        // Button ripple effect
        $('.btn').on('click', function(e) {
            var $btn = $(this);
            var x = e.pageX - $btn.offset().left;
            var y = e.pageY - $btn.offset().top;

            var $ripple = $('<span class="ripple"></span>');
            $ripple.css({
                left: x,
                top: y
            });

            $btn.append($ripple);

            setTimeout(function() {
                $ripple.remove();
            }, 600);
        });
    }

    // =====================================================
    // Add to Cart Functionality
    // =====================================================
    function initAddToCart() {
        $(document).on('click', '.add-to-cart-btn', function(e) {
            e.preventDefault();

            var $button = $(this);
            var productId = $button.data('product-id');
            var quantity = $('#productQty').val() || 1;

            // Disable button
            $button.addClass('loading').prop('disabled', true);

            $.ajax({
                url: awesometheme_ajax.ajax_url,
                type: 'POST',
                data: {
                    action: 'add_to_cart',
                    product_id: productId,
                    quantity: quantity,
                    nonce: awesometheme_ajax.nonce
                },
                success: function(response) {
                    if (response.success) {
                        // Update cart count in header
                        updateCartCount(response.data.count);

                        // Show success animation
                        $button.addClass('added');
                        $button.find('i').removeClass('bi-cart-plus').addClass('bi-check');

                        // Show toast notification
                        showToast(response.data.message || 'Товар додано до кошика!');

                        // Reset button after 2 seconds
                        setTimeout(function() {
                            $button.removeClass('added');
                            $button.find('i').removeClass('bi-check').addClass('bi-cart-plus');
                        }, 2000);
                    } else {
                        showToast('Помилка: ' + response.data, 'danger');
                    }
                },
                error: function() {
                    showToast('Помилка з\'єднання. Спробуйте ще раз.', 'danger');
                },
                complete: function() {
                    $button.removeClass('loading').prop('disabled', false);
                }
            });
        });
    }

    // =====================================================
    // Wishlist Functionality
    // =====================================================
    function initWishlist() {
        $(document).on('click', '.btn-wishlist, .btn-wishlist-single', function(e) {
            e.preventDefault();
            e.stopPropagation();

            var $button = $(this);
            var productId = $button.data('product-id');
            var isSinglePage = $button.hasClass('btn-wishlist-single');

            // Disable button temporarily
            $button.prop('disabled', true);

            $.ajax({
                url: awesometheme_ajax.ajax_url,
                type: 'POST',
                data: {
                    action: 'toggle_wishlist',
                    product_id: productId,
                    nonce: awesometheme_ajax.nonce
                },
                success: function(response) {
                    if (response.success) {
                        var $icon = $button.find('i');
                        var $text = $button.find('span');

                        if (response.data.added) {
                            // Added to wishlist
                            $button.addClass('active');
                            $icon.removeClass('bi-heart').addClass('bi-heart-fill');
                            $button.attr('title', 'Видалити зі списку бажань');

                            // Update text for single page button
                            if (isSinglePage && $text.length) {
                                $text.text('В списку бажань');
                            }
                        } else {
                            // Removed from wishlist
                            $button.removeClass('active');
                            $icon.removeClass('bi-heart-fill').addClass('bi-heart');
                            $button.attr('title', 'Додати до списку бажань');

                            // Update text for single page button
                            if (isSinglePage && $text.length) {
                                $text.text('До списку бажань');
                            }
                        }

                        // Show toast notification
                        showToast(response.data.message, response.data.added ? 'success' : 'info');
                    } else {
                        showToast('Помилка: ' + response.data, 'danger');
                    }
                },
                error: function() {
                    showToast('Помилка з\'єднання. Спробуйте ще раз.', 'danger');
                },
                complete: function() {
                    $button.prop('disabled', false);
                }
            });
        });
    }

    // =====================================================
    // Cart Page Functionality
    // =====================================================
    // Глобальні змінні для модальних вікон кошика
    var cartRemoveProductId = null;
    var $cartRemoveRow = null;

    function initCartPage() {
        // Remove from cart - show custom modal
        $(document).on('click', '.remove-from-cart-btn', function(e) {
            e.preventDefault();

            $cartRemoveRow = $(this).closest('tr');
            cartRemoveProductId = $cartRemoveRow.data('product-id');

            // Show custom modal
            $('#removeCartItemModal').addClass('show');
        });

        // Cancel button - hide modal
        $(document).on('click', '#cancelRemoveItem', function() {
            $('#removeCartItemModal').removeClass('show');
            cartRemoveProductId = null;
            $cartRemoveRow = null;
        });

        // Click on overlay - hide modal
        $(document).on('click', '#removeCartItemModal', function(e) {
            if ($(e.target).is('#removeCartItemModal')) {
                $('#removeCartItemModal').removeClass('show');
                cartRemoveProductId = null;
                $cartRemoveRow = null;
            }
        });

        // Confirm button - remove item
        $(document).on('click', '#confirmRemoveItem', function() {
            $('#removeCartItemModal').removeClass('show');

            if ($cartRemoveRow && cartRemoveProductId) {
                var $row = $cartRemoveRow;
                var productId = cartRemoveProductId;

                // Обнуляємо глобальні змінні одразу
                cartRemoveProductId = null;
                $cartRemoveRow = null;

                $row.addClass('loading');

                $.ajax({
                    url: awesometheme_ajax.ajax_url,
                    type: 'POST',
                    data: {
                        action: 'remove_from_cart',
                        product_id: productId,
                        nonce: awesometheme_ajax.nonce
                    },
                    success: function(response) {
                        if (response.success) {
                            $row.fadeOut(300, function() {
                                $(this).remove();
                                // Передаємо дані промокоду для оновлення знижки
                                updateCartTotals(response.data.total, response.data);
                                updateCartCount(response.data.count);

                                // If cart is empty, reload page
                                if (response.data.count === 0) {
                                    location.reload();
                                }
                            });
                        } else {
                            $row.removeClass('loading');
                        }
                    },
                    error: function() {
                        $row.removeClass('loading');
                    }
                });
            }
        });

        // Update quantity
        $(document).on('change', '.quantity-input', function() {
            var $row = $(this).closest('tr');
            var productId = $row.data('product-id');
            var quantity = parseInt($(this).val()) || 1;

            updateCartItem($row, productId, quantity);
        });

        // Quantity buttons
        $(document).on('click', '.quantity-btn', function() {
            var $row = $(this).closest('tr');
            var $input = $row.find('.quantity-input');
            var currentVal = parseInt($input.val()) || 1;
            var action = $(this).data('action');

            if (action === 'increase' && currentVal < 10) {
                $input.val(currentVal + 1);
            } else if (action === 'decrease' && currentVal > 1) {
                $input.val(currentVal - 1);
            }

            $input.trigger('change');
        });

        // Clear cart - show modal
        $(document).on('click', '#clearCartBtn', function() {
            $('#clearCartModal').addClass('show');
        });

        // Cancel clear cart
        $(document).on('click', '#cancelClearCart', function() {
            $('#clearCartModal').removeClass('show');
        });

        // Click on overlay - hide clear cart modal
        $(document).on('click', '#clearCartModal', function(e) {
            if ($(e.target).is('#clearCartModal')) {
                $('#clearCartModal').removeClass('show');
            }
        });

        // Confirm clear cart
        $(document).on('click', '#confirmClearCart', function() {
            $('#clearCartModal').removeClass('show');

            $.ajax({
                url: awesometheme_ajax.ajax_url,
                type: 'POST',
                data: {
                    action: 'clear_cart',
                    nonce: awesometheme_ajax.nonce
                },
                success: function() {
                    location.reload();
                }
            });
        });

        // =====================================================
        // Promo Code Functionality
        // =====================================================

        // Apply promo code
        $(document).on('click', '#applyPromoBtn', function() {
            var $btn = $(this);
            var $input = $('#promoCodeInput');
            var code = $input.val().trim();

            if (!code) {
                showPromoError('Введіть промокод');
                return;
            }

            $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm"></span>');

            $.ajax({
                url: awesometheme_ajax.ajax_url,
                type: 'POST',
                data: {
                    action: 'apply_promo',
                    promo_code: code,
                    nonce: awesometheme_ajax.nonce
                },
                success: function(response) {
                    if (response.success) {
                        // Показуємо застосований промокод
                        $('#promoInputSection').addClass('d-none');
                        $('#appliedPromoSection').removeClass('d-none');
                        $('#appliedPromoCode').text(response.data.code);
                        $('#appliedPromoDiscount').text('(-' + response.data.discount_text + ')');

                        // Оновлюємо підсумок
                        $('#promoDiscountRow').removeClass('d-none');
                        $('#promoCodeDisplay').text(response.data.code);
                        $('#promoDiscountAmount').text('-' + response.data.discount_amount + ' ₴');
                        $('#cartTotal').text(response.data.new_total + ' ₴');

                        // Показуємо повідомлення
                        showToast(response.data.message, 'success');
                    } else {
                        showPromoError(response.data.message);
                    }
                },
                error: function() {
                    showPromoError('Помилка з\'єднання. Спробуйте ще раз.');
                },
                complete: function() {
                    $btn.prop('disabled', false).text('Застосувати');
                }
            });
        });

        // Enter key for promo input
        $(document).on('keypress', '#promoCodeInput', function(e) {
            if (e.which === 13) {
                $('#applyPromoBtn').click();
            }
        });

        // Remove promo code
        $(document).on('click', '#removePromoBtn', function() {
            var $btn = $(this);
            $btn.prop('disabled', true);

            $.ajax({
                url: awesometheme_ajax.ajax_url,
                type: 'POST',
                data: {
                    action: 'remove_promo',
                    nonce: awesometheme_ajax.nonce
                },
                success: function(response) {
                    if (response.success) {
                        // Перезавантажуємо сторінку для оновлення всіх сум
                        location.reload();
                    }
                },
                complete: function() {
                    $btn.prop('disabled', false);
                }
            });
        });

        // Show promo error
        function showPromoError(message) {
            var $error = $('#promoError');
            var $input = $('#promoCodeInput');

            $error.text(message).show();
            $input.addClass('is-invalid');

            setTimeout(function() {
                $error.fadeOut();
                $input.removeClass('is-invalid');
            }, 3000);
        }
    }

    function updateCartItem($row, productId, quantity) {
        $row.addClass('loading');

        $.ajax({
            url: awesometheme_ajax.ajax_url,
            type: 'POST',
            data: {
                action: 'update_cart',
                product_id: productId,
                quantity: quantity,
                nonce: awesometheme_ajax.nonce
            },
            success: function(response) {
                if (response.success) {
                    // Передаємо дані промокоду для оновлення знижки
                    updateCartTotals(response.data.total, response.data);
                    updateCartCount(response.data.count);

                    // Update row subtotal (simplified calculation)
                    var price = parseFloat($row.find('td:eq(1)').text().replace(' ₴', '').replace(',', ''));
                    var subtotal = price * quantity;
                    $row.find('.subtotal').text(subtotal.toFixed(2) + ' ₴');
                }
            },
            complete: function() {
                $row.removeClass('loading');
            }
        });
    }

    // =====================================================
    // Product Gallery
    // =====================================================
    function initProductGallery() {
        $(document).on('click', '.gallery-thumb', function() {
            var fullSrc = $(this).data('full');

            // Update main image
            $('#mainImage').attr('src', fullSrc);

            // Update active state
            $('.gallery-thumb').removeClass('active');
            $(this).addClass('active');
        });
    }

    // =====================================================
    // Quantity Buttons on Single Product
    // =====================================================
    function initQuantityButtons() {
        $('#decreaseQty').on('click', function() {
            var $input = $('#productQty');
            var val = parseInt($input.val()) || 1;
            if (val > 1) {
                $input.val(val - 1);
            }
        });

        $('#increaseQty').on('click', function() {
            var $input = $('#productQty');
            var val = parseInt($input.val()) || 1;
            if (val < 10) {
                $input.val(val + 1);
            }
        });
    }

    // =====================================================
    // Back to Top Button
    // =====================================================
    function initBackToTop() {
        var $backToTop = $('#backToTop');

        $(window).on('scroll', function() {
            if ($(this).scrollTop() > 300) {
                $backToTop.addClass('show');
            } else {
                $backToTop.removeClass('show');
            }
        });

        $backToTop.on('click', function() {
            $('html, body').animate({
                scrollTop: 0
            }, 500);
        });
    }

    // =====================================================
    // Helper Functions
    // =====================================================
    function updateCartCount(count) {
        $('.cart-count, #headerCartCount, #cartBadge').text(count);

        if (count === 0) {
            $('.cart-count').hide();
        } else {
            $('.cart-count').show();
        }
    }

    function updateCartTotals(total, promoData) {
        var formattedTotal = parseFloat(total).toFixed(2) + ' ₴';
        $('#cartItemsTotal').text(formattedTotal);

        // Якщо є промокод, оновлюємо знижку та фінальну суму
        if (promoData && promoData.has_promo) {
            $('#promoDiscountAmount').text('-' + promoData.discount_amount + ' ₴');
            $('#cartTotal').text(promoData.new_total + ' ₴');
        } else {
            // Якщо немає промокоду, показуємо загальну суму без знижки
            $('#cartTotal').text(formattedTotal);
        }
    }

    function showToast(message, type) {
        type = type || 'success';

        var $toast = $('#cartToast');
        var $toastBody = $toast.find('.toast-body');
        var $toastHeader = $toast.find('.toast-header');

        $toastBody.text(message);

        // Update color based on type
        $toastHeader.removeClass('bg-success bg-danger bg-warning')
                    .addClass('bg-' + type);

        var toast = new bootstrap.Toast($toast[0], {
            delay: 3000
        });
        toast.show();
    }

    // =====================================================
    // Checkout Form Handling
    // =====================================================
    $(document).on('change', 'input[name="delivery"]', function() {
        var delivery = $(this).val();
        var $addressSection = $('#deliveryAddress');

        if (delivery === 'pickup') {
            $addressSection.slideUp();
        } else {
            $addressSection.slideDown();
        }
    });

    // Показуємо/ховаємо інформацію про sandbox залежно від способу оплати
    $(document).on('change', 'input[name="payment"]', function() {
        var payment = $(this).val();
        var $sandboxInfo = $('#sandboxInfo');

        if (payment === 'wayforpay') {
            $sandboxInfo.slideDown();
        } else {
            $sandboxInfo.slideUp();
        }
    });

    // Checkout form submission
    $(document).on('submit', '#checkoutForm', function(e) {
        e.preventDefault();

        var $form = $(this);
        var $submitBtn = $form.find('button[type="submit"]');
        var originalBtnHtml = $submitBtn.html();

        // Check terms agreement
        if (!$('#agreeTerms').is(':checked')) {
            showToast('Будь ласка, погодьтесь з політикою конфіденційності', 'danger');
            return;
        }

        // Validate delivery fields if not pickup
        var delivery = $('input[name="delivery"]:checked').val();
        if (delivery !== 'pickup') {
            if (!$('#city').val().trim()) {
                showToast('Вкажіть місто доставки', 'danger');
                $('#city').focus();
                return;
            }
            if (!$('#warehouse').val().trim()) {
                showToast('Вкажіть відділення або адресу', 'danger');
                $('#warehouse').focus();
                return;
            }
        }

        // Disable button and show loading
        $submitBtn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm"></span> Обробка...');

        // Collect form data
        var formData = $form.serializeArray();
        formData.push({ name: 'action', value: 'create_order' });
        formData.push({ name: 'nonce', value: awesometheme_ajax.nonce });

        $.ajax({
            url: awesometheme_ajax.ajax_url,
            type: 'POST',
            data: formData,
            timeout: 30000, // 30 секунд timeout
            success: function(response) {
                if (response.success) {
                    showToast(response.data.message, 'success');

                    // Очищаємо збережені дані форми
                    ['first_name', 'last_name', 'email', 'phone', 'city', 'warehouse', 'comment', 'firstName', 'lastName', 'checkout_delivery', 'checkout_payment'].forEach(function(field) {
                        localStorage.removeItem('checkout_' + field);
                    });

                    // Redirect to payment page or success page
                    if (response.data.redirect) {
                        setTimeout(function() {
                            window.location.href = response.data.redirect;
                        }, 1000);
                    } else {
                        // Якщо немає redirect - повертаємо кнопку
                        $submitBtn.prop('disabled', false).html(originalBtnHtml);
                    }
                } else {
                    showToast(response.data.message || 'Помилка оформлення замовлення', 'danger');
                    $submitBtn.prop('disabled', false).html(originalBtnHtml);
                }
            },
            error: function(xhr, status, error) {
                console.error('Checkout AJAX Error:', status, error);
                if (status === 'timeout') {
                    showToast('Час очікування вичерпано. Спробуйте ще раз.', 'danger');
                } else {
                    showToast('Помилка з\'єднання. Спробуйте ще раз.', 'danger');
                }
                $submitBtn.prop('disabled', false).html(originalBtnHtml);
            },
            complete: function() {
                // Якщо через 35 секунд кнопка все ще disabled і ми не перенаправили - розблоковуємо
                setTimeout(function() {
                    if ($submitBtn.prop('disabled') && window.location.href.indexOf('/checkout') !== -1) {
                        $submitBtn.prop('disabled', false).html(originalBtnHtml);
                    }
                }, 35000);
            }
        });
    });

    // =====================================================
    // Auth Tabs (Login/Register)
    // =====================================================
    function initAuthTabs() {
        // Check if we're on the login page with auth tabs
        var $authTabs = $('#authTabs');
        if ($authTabs.length === 0) return;

        // Check URL hash for tab switching
        var hash = window.location.hash;
        if (hash === '#register') {
            // Switch to register tab
            var registerTab = document.getElementById('register-tab');
            if (registerTab) {
                var tab = new bootstrap.Tab(registerTab);
                tab.show();
            }
        }

        // Update hash when switching tabs
        $authTabs.find('[data-bs-toggle="tab"]').on('shown.bs.tab', function(e) {
            var target = $(e.target).data('bs-target');
            if (target === '#register') {
                history.replaceState(null, null, '#register');
            } else {
                history.replaceState(null, null, window.location.pathname);
            }
        });
    }


})(jQuery);

