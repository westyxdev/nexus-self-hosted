(function () {
  try {
    var cookies = document.cookie ? document.cookie.split(';') : [];
    for (var i = 0; i < cookies.length; i++) {
      var part = cookies[i].trim();
      if (part.indexOf('nx-theme=') === 0) {
        if (part.slice(9) === 'light') {
          document.documentElement.setAttribute('data-theme', 'light');
        }
        break;
      }
    }
  } catch (e) {
    // Default dark theme stays active when cookie access is restricted.
  }
})();
