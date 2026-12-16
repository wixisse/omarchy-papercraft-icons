<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Stremio</title>
  <desc>Stremio's rounded diamond in the main color with a pale play button, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The diamond; one hard shadow, as Hype's slides. -->
    <rect x="129.5" y="129.5" width="253" height="253" rx="38" fill="{{ icon_shadow }}" transform="translate(0 8) rotate(45 256 256)"/>
    <rect x="129.5" y="129.5" width="253" height="253" rx="38" fill="url(#main)" transform="rotate(45 256 256)"/>
    <!-- Play, pale. -->
    <path d="M232 194L310 256L232 318Z" fill="{{ icon_paper }}" stroke="{{ icon_paper }}" stroke-width="26" stroke-linejoin="round"/>
  </g>
</svg>
