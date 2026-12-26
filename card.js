// Buttons on a card page. The page itself is static HTML built by tools/build.mjs.
(function () {
  const card = document.getElementById('card');
  const img = document.getElementById('barcode');
  if (!card || !img) return;
  const id = card.dataset.id;
  const code = card.dataset.code;
  const text = document.documentElement.lang === 'nl'
    ? { on: '★ Favoriet', off: '☆ Favoriet', copied: 'Gekopieerd', hint: 'tik ergens om te sluiten · tik op de code om te draaien' }
    : { on: '★ Favorited', off: '☆ Favorite', copied: 'Copied', hint: 'tap anywhere to close · tap the code to rotate' };

  const favoriteButton = document.getElementById('favorite');
  function updateFavoriteButton() {
    const active = PC.isFavorite(id);
    favoriteButton.textContent = active ? text.on : text.off;
    favoriteButton.setAttribute('aria-pressed', active ? 'true' : 'false');
  }
  updateFavoriteButton();
  favoriteButton.addEventListener('click', () => {
    PC.toggleFavorite(id);
    updateFavoriteButton();
  });

  document.getElementById('copy').addEventListener('click', () => {
    navigator.clipboard.writeText(code).then(() => {
      const b = document.getElementById('copy');
      const old = b.textContent;
      b.textContent = text.copied;
      setTimeout(() => b.textContent = old, 1500);
    });
  });

  function openFullscreen() {
    const overlay = document.createElement('div');
    overlay.className = 'scan-overlay';
    const big = img.cloneNode();
    big.removeAttribute('id');
    const hint = document.createElement('div');
    hint.className = 'scan-hint';
    hint.textContent = text.hint;
    overlay.append(big, hint);
    document.body.appendChild(overlay);
    big.addEventListener('click', e => {
      e.stopPropagation();
      overlay.classList.toggle('rotated');
    });
    const close = () => { overlay.remove(); document.removeEventListener('keydown', escHandler); };
    const escHandler = e => { if (e.key === 'Escape') close(); };
    overlay.addEventListener('click', close);
    document.addEventListener('keydown', escHandler);
    PC.log('fullscreen', { storeId: id });
  }
  document.getElementById('fullscreen').addEventListener('click', openFullscreen);
  img.addEventListener('click', openFullscreen);
  PC.log('open', { storeId: id });
})();
