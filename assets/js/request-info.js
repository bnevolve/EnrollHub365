(() => {
  const form = document.getElementById('request-info-form');
  if (!form) return;

  const fields = form.querySelector('fieldset');

  form.addEventListener('submit', (event) => {
    event.preventDefault();

    for (const field of [form.elements.namedItem('name'), form.elements.namedItem('message')]) {
      if (!field.value.trim()) {
        field.setCustomValidity('Please enter a value that is not only whitespace.');
        field.addEventListener('input', () => field.setCustomValidity(''), { once: true });
        field.reportValidity();
        return;
      }
    }

    const name = form.elements.namedItem('name').value.trim();
    const email = form.elements.namedItem('email').value.trim();
    const message = form.elements.namedItem('message').value.trim();
    const subject = encodeURIComponent('EnrollHub365 information request');
    const body = encodeURIComponent(`Name: ${name}\r\nEmail: ${email}\r\n\r\n${message}`);
    window.location.href = `mailto:?subject=${subject}&body=${body}`;
  });

  fields.disabled = false;
  document.getElementById('request-info-unavailable').hidden = true;
})();
