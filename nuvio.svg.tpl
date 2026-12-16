<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Nuvio</title>
  <desc>Nuvio's layered play mark: a rounded play shape in the main color with a dark play inside it and a pale play at its heart, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The play shape; one hard shadow, as Hype's slides. -->
    <path d="M146 152L372 256L146 360Z" fill="{{ icon_shadow }}" stroke="{{ icon_shadow }}" stroke-width="96" stroke-linejoin="round" transform="translate(0 8)"/>
    <path d="M146 152L372 256L146 360Z" fill="url(#main)" stroke="url(#main)" stroke-width="96" stroke-linejoin="round"/>
    <!-- The inner dark play; icon_contrast stays dark on light themes so the pale heart always reads. -->
    <path d="M206 192L326 256L206 320Z" fill="{{ icon_contrast }}" stroke="{{ icon_contrast }}" stroke-width="54" stroke-linejoin="round"/>
    <!-- The heart, pale. -->
    <path d="M238 226L278 256L238 286Z" fill="{{ icon_paper }}" stroke="{{ icon_paper }}" stroke-width="20" stroke-linejoin="round"/>
  </g>
</svg>
