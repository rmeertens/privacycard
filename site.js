// Small helpers shared by the pages. Store data lives in stores.js.
(function () {
  const COUNTRY_CODES = {
    'United Kingdom': 'UK',
    'Netherlands': 'NL',
    'Belgium': 'BE',
    'Germany': 'DE',
    'France': 'FR',
    'Ireland': 'IE',
    'Spain': 'ES',
    'Italy': 'IT'
  };

  function countries(store) {
    return store.country.split('/').map(c => c.trim()).filter(Boolean);
  }

  window.PC = {
    // First listed country is used for grouping on the home page.
    primaryCountry(store) {
      return countries(store)[0] || 'Elsewhere';
    },

    countryCode(store) {
      return countries(store)
        .map(c => COUNTRY_CODES[c] || c.slice(0, 2).toUpperCase())
        .join('·');
    },

    // True when dark text reads better than white on this brand colour.
    isLight(hex) {
      const m = /^#?([0-9a-f]{6})$/i.exec(hex || '');
      if (!m) return false;
      const n = parseInt(m[1], 16);
      const lin = v => {
        v /= 255;
        return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4);
      };
      const L = 0.2126 * lin(n >> 16) + 0.7152 * lin((n >> 8) & 255) + 0.0722 * lin(n & 255);
      return L > 0.3;
    },

    // "2623068685576" -> "2623 0686 8557 6", easier to read out or type in.
    groupDigits(code) {
      const s = String(code);
      return /^\d+$/.test(s) ? s.replace(/(.{4})(?=.)/g, '$1 ') : s;
    },

    favorites() {
      try {
        const value = JSON.parse(localStorage.getItem('privacycard:favorites') || '[]');
        return Array.isArray(value) ? value.filter(x => typeof x === 'string') : [];
      } catch (err) {
        return [];
      }
    },

    isFavorite(id) {
      return this.favorites().includes(id);
    },

    toggleFavorite(id) {
      const favorites = this.favorites();
      const next = favorites.includes(id)
        ? favorites.filter(x => x !== id)
        : favorites.concat(id);
      try {
        localStorage.setItem('privacycard:favorites', JSON.stringify(next));
      } catch (err) {}
      return next.includes(id);
    },

    // Anonymous counts of card opens, full-screen taps and searches; see privacy.html.
    // Fire and forget, and only on the live site. A plain-text POST needs no CORS setup.
    log(type, fields) {
      if (location.hostname !== 'privacycard.meertens.dev') return;
      if (/bot|crawl|spider/i.test(navigator.userAgent)) return;
      try {
        fetch('https://yao3pjbh6c3ruz2bjeiplv2egq0hdyaz.lambda-url.eu-west-1.on.aws/', {
          method: 'POST',
          mode: 'no-cors',
          credentials: 'omit',
          referrerPolicy: 'no-referrer',
          keepalive: true, // still delivered when the visitor moves to another page
          body: JSON.stringify(Object.assign({ type: type, source: 'web' }, fields))
        }).catch(() => {});
      } catch (err) {}
    },

    escape(s) {
      return String(s).replace(/[&<>"']/g, c => ({
        '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
      }[c]));
    }
  };

  const year = document.getElementById('year');
  if (year) year.textContent = new Date().getFullYear();
})();
