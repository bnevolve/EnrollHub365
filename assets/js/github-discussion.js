(() => {
  const form = document.getElementById('github-discussion-form');
  if (!form) return;

  form.addEventListener('submit', (event) => {
    event.preventDefault();

    const name = form.elements.namedItem('name').value.trim();
    const email = form.elements.namedItem('email').value.trim();
    const organization = form.elements.namedItem('organization').value.trim();
    const subject = form.elements.namedItem('subject').value.trim();
    const message = form.elements.namedItem('message').value.trim();

    for (const [field, value] of [
      [form.elements.namedItem('name'), name],
      [form.elements.namedItem('email'), email],
      [form.elements.namedItem('subject'), subject],
      [form.elements.namedItem('message'), message]
    ]) {
      if (!value) {
        field.setCustomValidity('Please enter a value that is not only whitespace.');
        field.reportValidity();
        field.addEventListener('input', () => field.setCustomValidity(''), { once: true });
        return;
      }
    }

    const body = [
      `Name: ${name}`,
      `Email: ${email}`,
      organization ? `Organization: ${organization}` : null,
      '',
      message
    ].filter(line => line !== null).join('\n');

    const parameters = new URLSearchParams({
      category: 'general',
      title: subject,
      body
    });
    const discussionUrl = `https://github.com/bnevolve/EnrollHub365/discussions/new?${parameters.toString()}`;

    window.open(discussionUrl, '_blank', 'noopener,noreferrer');
  });
})();
