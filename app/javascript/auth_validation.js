$(document).ready(function () {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  const passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$/;

  function setFieldState($input, isValid, message) {
    const $feedback = $input.closest('.mb-3, .mb-4').find('.invalid-feedback');
    if (isValid) {
      $input.removeClass('is-invalid').addClass('is-valid');
      $feedback.text('');
    } else {
      $input.removeClass('is-valid').addClass('is-invalid');
      $feedback.text(message);
    }
    return isValid;
  }

  function validateName() {
    const $el = $('#user_name');
    if (!$el.length) return true;
    const val = $el.val().trim();
    if (val.length < 2) return setFieldState($el, false, 'Name must be at least 2 characters.');
    return setFieldState($el, true, '');
  }

  function validateEmail() {
    const $el = $('#user_email');
    if (!$el.length) return true;
    const val = $el.val().trim();
    if (!val) return setFieldState($el, false, 'Email is required.');
    if (!emailRegex.test(val)) return setFieldState($el, false, 'Enter a valid email address.');
    return setFieldState($el, true, '');
  }

  function validatePassword() {
    const $el = $('#user_password');
    if (!$el.length) return true;
    const val = $el.val();
    if (!passwordRegex.test(val)) {
      return setFieldState($el, false, 'Min 8 chars with 1 uppercase, 1 lowercase, and 1 number.');
    }
    return setFieldState($el, true, '');
  }

  function validatePasswordConfirmation() {
    const $el = $('#user_password_confirmation');
    if (!$el.length) return true;
    const val = $el.val();
    if (!val || val !== $('#user_password').val()) {
      return setFieldState($el, false, 'Passwords do not match.');
    }
    return setFieldState($el, true, '');
  }

  // Real-time validation
  $('#user_name').on('blur input', validateName);
  $('#user_email').on('blur input', validateEmail);
  $('#user_password').on('blur input', function () {
    validatePassword();
    if ($('#user_password_confirmation').val().length > 0) {
      validatePasswordConfirmation();
    }
  });
  $('#user_password_confirmation').on('blur input', validatePasswordConfirmation);

  // Eye icon password toggle
  $('.toggle-password').on('click', function () {
    const $input = $($(this).data('target'));
    const $icon = $(this).find('i');
    const isPassword = $input.attr('type') === 'password';
    $input.attr('type', isPassword ? 'text' : 'password');
    $icon.toggleClass('bi-eye bi-eye-slash');
  });

  // Submit guard + loading spinner
  $('#signup-form').on('submit', function (e) {
    const isValid =
      Boolean(validateName() & validateEmail() & validatePassword() & validatePasswordConfirmation());

    if (!isValid) {
      e.preventDefault();
      return false;
    }

    const $btn = $(this).find('button[type="submit"]');
    $btn.prop('disabled', true);
    $btn.find('.spinner-border').removeClass('d-none');
  });

    // Login form validation
  $('#login-form').on('submit', function (e) {
    const $email = $('#login_email');
    const $password = $('#login_password');

    const emailOk = emailRegex.test($email.val().trim())
      ? setFieldState($email, true, '')
      : setFieldState($email, false, 'Enter a valid email address.');

    const passOk = $password.val().length > 0
      ? setFieldState($password, true, '')
      : setFieldState($password, false, 'Password is required.');

    if (!(emailOk & passOk)) {
      e.preventDefault();
      return false;
    }

    const $btn = $(this).find('button[type="submit"]');
    $btn.prop('disabled', true);
    $btn.find('.spinner-border').removeClass('d-none');
  });

    $('#reset-password-form').on('submit', function (e) {
    const isValid = Boolean(validatePassword() & validatePasswordConfirmation());
    if (!isValid) {
      e.preventDefault();
      return false;
    }
    const $btn = $(this).find('button[type="submit"]');
    $btn.prop('disabled', true);
    $btn.find('.spinner-border').removeClass('d-none');
  });


});

