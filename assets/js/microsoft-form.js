(() => {
  const allowedHosts = new Set(['forms.cloud.microsoft', 'forms.office.com']);

  function validUrl(value) {
    if (!value || /[\u0000-\u0020\u007f\\]/.test(value)) return null;
    let url;
    try {
      url = new URL(value);
    } catch (error) {
      if (!(error instanceof TypeError)) throw error;
      return null;
    }
    if (url.protocol !== 'https:' || !allowedHosts.has(url.hostname) ||
        url.username || url.password || url.port) return null;
    return url.href;
  }

  document.querySelectorAll('.eh-microsoft-form').forEach((container) => {
    const embed = validUrl(container.dataset.embedUrl);
    const share = validUrl(container.dataset.shareUrl);
    const status = container.querySelector('.eh-form-status');
    const link = container.querySelector('.eh-form-link');
    const frame = container.querySelector('.eh-form-frame');
    const invalid = (container.dataset.embedUrl && !embed) || (container.dataset.shareUrl && !share);

    if (share) {
      link.href = share;
      link.hidden = false;
    }
    if (embed) {
      frame.src = embed;
      frame.hidden = false;
    }

    if (invalid) {
      status.textContent = 'A form link is invalid. Contact the site maintainer.';
    } else if (embed && share) {
      status.textContent = 'If the form does not load below, open it in Microsoft Forms.';
    } else if (share) {
      status.textContent = 'Open this form in Microsoft Forms using the link below.';
    } else if (embed) {
      status.textContent = 'The form is shown below. A direct link is not configured.';
    } else {
      status.textContent = 'This form has not been configured yet.';
    }
  });
})();
