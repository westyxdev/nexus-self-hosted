(function () {
  /* Double-submit guard (disables submit buttons in a microtask so submitter name/value stays in POST) */
  document.querySelectorAll('form[data-disable-on-submit]').forEach(function (form) {
    form.addEventListener('submit', function (event) {
      if (form.getAttribute('data-submitting') === 'true') {
        event.preventDefault();
        return;
      }
      form.querySelectorAll('input[data-otp-input]').forEach(function (otp) {
        otp.value = otp.value.replace(/\s+/g, '');
      });
      form.setAttribute('data-submitting', 'true');
      var buttons = form.querySelectorAll('button[type="submit"], input[type="submit"]');
      window.setTimeout(function () {
        buttons.forEach(function (btn) {
          btn.disabled = true;
        });
      }, 0);
    });
  });

  /* Re-enable submit buttons if user navigates back via bfcache */
  window.addEventListener('pageshow', function (event) {
    if (!event.persisted) return;
    document.querySelectorAll('form[data-disable-on-submit]').forEach(function (form) {
      form.removeAttribute('data-submitting');
      form.querySelectorAll('button[type="submit"], input[type="submit"]').forEach(function (btn) {
        btn.disabled = false;
      });
    });
  });

  /* Password show/hide toggle */
  document.querySelectorAll('.kc-eye').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var wrap = btn.closest('.kc-input-wrap');
      if (!wrap) return;
      var input = wrap.querySelector('input');
      if (!input) return;
      var revealing = input.type === 'password';
      input.type = revealing ? 'text' : 'password';
      btn.classList.toggle('is-visible', revealing);
      btn.setAttribute('aria-pressed', revealing ? 'true' : 'false');
      btn.setAttribute('aria-label', revealing ? 'Hide password' : 'Show password');
    });
  });

  /* 3-segment password strength indicator */
  var LABELS = {
    none: '',
    weak: 'Weak password',
    fair: 'Fair password',
    strong: 'Strong password'
  };

  function evaluateStrength(value) {
    if (!value) return 'none';
    var classes = 0;
    if (/[a-z]/.test(value)) classes++;
    if (/[A-Z]/.test(value)) classes++;
    if (/[0-9]/.test(value)) classes++;
    if (/[^A-Za-z0-9]/.test(value)) classes++;
    if (value.length < 8 || classes <= 1) return 'weak';
    if ((value.length >= 12 && classes >= 3) || (value.length >= 10 && classes === 4)) return 'strong';
    return 'fair';
  }

  document.querySelectorAll('input[data-password-strength]').forEach(function (input) {
    var targetId = input.getAttribute('data-password-strength');
    var meter = targetId ? document.getElementById(targetId) : document.getElementById('kc-pw-strength');
    if (!meter) return;
    var label = meter.querySelector('.kc-pw-label');

    function update() {
      var level = evaluateStrength(input.value);
      meter.setAttribute('data-strength', level);
      if (label) label.textContent = LABELS[level] || '';
    }

    input.addEventListener('input', update);
    update();
  });

  /* TOTP manual setup secret copy */
  var copyBtn = document.getElementById('kc-copy-secret');
  if (copyBtn) {
    var copyTimer = null;
    var copyLabel = copyBtn.querySelector('.kc-copy-label');
    var defaultLabel = copyLabel ? copyLabel.textContent : 'Copy';
    copyBtn.addEventListener('click', function () {
      var secret = copyBtn.getAttribute('data-secret') || '';
      if (!secret || !navigator.clipboard) return;
      navigator.clipboard.writeText(secret).then(function () {
        copyBtn.setAttribute('data-copied', 'true');
        if (copyLabel) copyLabel.textContent = 'Copied';
        if (copyTimer) window.clearTimeout(copyTimer);
        copyTimer = window.setTimeout(function () {
          copyBtn.removeAttribute('data-copied');
          if (copyLabel) copyLabel.textContent = defaultLabel;
        }, 1500);
      }).catch(function () {});
    });
  }

  /* WebAuthn error retry action */
  var retryBtn = document.getElementById('kc-try-again');
  if (retryBtn) {
    retryBtn.addEventListener('click', function () {
      var retryInput = document.getElementById('isSetRetry');
      var execInput = document.getElementById('executionValue');
      var errorForm = document.getElementById('kc-error-credential-form');
      if (!retryInput || !execInput || !errorForm) return;
      retryInput.value = 'retry';
      execInput.value = retryBtn.getAttribute('data-execution') || '';
      if (typeof errorForm.requestSubmit === 'function') {
        errorForm.requestSubmit();
      } else {
        errorForm.submit();
      }
    });
  }
})();
