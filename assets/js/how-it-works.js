(() => {
  const INTERVAL = 4000;
  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  document.querySelectorAll('.eh-enroll-sequence, .eh-requestor-switch').forEach((box) => {
    const slides = [...box.children].filter((el) => el.tagName === 'DIV');
    if (slides.length < 2) return;
    const targets = [...box.querySelectorAll('[id$="-view"]')];
    let index = 0;
    let timer;

    const show = (i) => {
      index = (i + slides.length) % slides.length;
      slides.forEach((s, n) => { s.style.display = n === index ? 'block' : 'none'; });
    };
    const start = () => {
      if (reduceMotion) return;
      clearInterval(timer);
      timer = setInterval(() => show(index + 1), INTERVAL);
    };

    box.addEventListener('click', (event) => {
      const link = event.target.closest('a[href^="#"]');
      if (!link) return;
      const n = targets.findIndex((t) => '#' + t.id === link.getAttribute('href'));
      if (n < 0) return;
      event.preventDefault();
      show(n);
      start();
    });
    box.addEventListener('mouseenter', () => clearInterval(timer));
    box.addEventListener('mouseleave', start);
    box.addEventListener('focusin', () => clearInterval(timer));
    box.addEventListener('focusout', start);

    show(0);
    start();
  });
})();
