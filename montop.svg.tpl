<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Montop</title>
  <desc>An activity monitor seen from the front: a tile in the main color with a live pulse cut through it in the dark body, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="76" y="84" width="360" height="360" rx="56" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="84" width="360" height="360" rx="56" fill="url(#main)"/>
    <!-- The pulse: the system's own heartbeat, cut out to the dark body. -->
    <path d="M116 280H172L204 188L252 376L296 212L326 280H400" fill="none" stroke="{{ icon_body }}" stroke-width="34" stroke-linecap="round" stroke-linejoin="round"/>
  </g>
</svg>
