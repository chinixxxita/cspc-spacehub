(() => {
  'use strict';
  const status = document.getElementById('formStatus');
  const clock = document.getElementById('statusClock');
  const updateClock = () => {
    if (!clock) return;
    clock.dateTime = new Date().toISOString();
    clock.textContent = new Intl.DateTimeFormat(undefined, { dateStyle: 'medium', timeStyle: 'short' }).format(new Date());
  };
  updateClock();
  // Update only on user interaction; no polling or external service is used.
  document.addEventListener('input', () => { if (status) status.textContent = 'Editing'; });
  document.addEventListener('change', () => { if (status) status.textContent = 'Changes entered'; });

  const messageFor = (field) => {
    if (field.validity.valueMissing) return 'This field is required. Please provide a value.';
    if (field.validity.typeMismatch) return field.type === 'email' ? 'Enter a valid email address (example: name@cspc.edu.ph).' : 'Enter a value in the required format.';
    if (field.validity.tooShort) return `Enter at least ${field.minLength} characters.`;
    if (field.validity.tooLong) return `Use no more than ${field.maxLength} characters.`;
    if (field.validity.rangeUnderflow) return `Choose a value on or after ${field.min || 'the minimum allowed'}.`;
    if (field.validity.rangeOverflow) return `Choose a value on or before ${field.max || 'the maximum allowed'}.`;
    if (field.validity.stepMismatch) return 'Choose a value that follows the permitted increments.';
    if (field.validity.patternMismatch) return field.dataset.errorMessage || 'Use the required format shown in the field hint.';
    if (field.validity.badInput) return 'Enter a valid value.';
    return 'Check this value and try again.';
  };
  const clearError = (field) => {
    field.classList.remove('input-invalid');
    field.removeAttribute('aria-invalid');
    const id = field.id ? `${field.id}-error` : '';
    const old = id && document.getElementById(id);
    if (old) old.remove();
  };
  const showError = (field, message) => {
    field.classList.add('input-invalid');
    field.setAttribute('aria-invalid', 'true');
    const id = field.id ? `${field.id}-error` : `field-error-${Math.random().toString(36).slice(2)}`;
    let node = document.getElementById(id);
    if (!node) {
      node = document.createElement('span'); node.id = id; node.className = 'field-error';
      field.insertAdjacentElement('afterend', node);
    }
    node.textContent = message;
    field.setAttribute('aria-describedby', [field.getAttribute('aria-describedby'), id].filter(Boolean).join(' '));
  };
  document.querySelectorAll('form').forEach((form) => {
    const controls = Array.from(form.querySelectorAll('input, select, textarea')).filter((x) => !['_csrf','hidden','submit','button'].includes(x.type));
    controls.forEach((field) => {
      field.addEventListener('input', () => {
        if (field.checkValidity()) clearError(field);
        else if (field.getAttribute('aria-invalid') === 'true') showError(field, messageFor(field));
      });
      field.addEventListener('change', () => {
        if (field.checkValidity()) clearError(field);
      });
    });
    form.addEventListener('submit', (event) => {
      let firstInvalid = null;
      controls.forEach((field) => {
        if (!field.willValidate) return;
        if (!field.checkValidity()) {
          showError(field, messageFor(field));
          if (!firstInvalid) firstInvalid = field;
        } else clearError(field);
      });
      const password = form.querySelector('[name="password"]');
      const confirm = form.querySelector('[name="confirm_password"]');
      if (password && confirm && password.value !== confirm.value) {
        showError(confirm, 'Passwords do not match. Re-enter the same password.');
        if (!firstInvalid) firstInvalid = confirm;
      }
      const from = form.querySelector('[name="from"], [name="start_date"]');
      const to = form.querySelector('[name="to"], [name="end_date"]');
      if (from && to && from.value && to.value && to.value < from.value) {
        showError(to, 'The end date must be the same as or later than the start date.');
        if (!firstInvalid) firstInvalid = to;
      }
      if (firstInvalid) {
        event.preventDefault();
        firstInvalid.focus();
        if (status) status.textContent = 'Please correct the highlighted fields';
      } else if (status) status.textContent = 'Submitting';
    });
  });
})();
