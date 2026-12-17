<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Helium</title>
  <desc>Helium's six-bladed spark in the theme's main color inside a rounded-square tile with the border and hard shadow of Telegram's and OpenCode's tiles.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="spark" d="M145.966 207.813L128 221L110.034 207.813L118.198 144.891L67.4689 183.379L47 174.5L49.4993 152.438L108.391 128L49.4993 103.562L47 81.5L67.4689 72.6214L118.198 111.109L110.034 48.1871L128 35L145.966 48.1871L137.802 111.109L188.531 72.6214L209 81.5L206.501 103.562L147.609 128L206.501 152.438L209 174.5L188.531 183.379L137.802 144.891L145.966 207.813Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="76" y="76" width="360" height="360" rx="90" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="76" width="360" height="360" rx="90" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- Helium's own six-bladed spark, in the theme's main color. -->
    <use href="#spark" fill="url(#main)" transform="translate(256 256) scale(1.40625) translate(-128 -128)"/>
  </g>
</svg>
