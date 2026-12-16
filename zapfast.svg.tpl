<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>ZapFast</title>
  <desc>ZapFast seen from the front: a chat bubble in the main color with a lightning bolt cut through it in the dark body, the same border as OpenCode's window, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="bubble" d="M8 2.5h8a7.5 7.5 0 0 1 0 15h-5.5l-5.7 4.7a.5.5 0 0 1-.8-.4v-5.9a7.5 7.5 0 0 1 4-13.4z"/>
    <path id="bolt" d="M13.7 3.9 7.2 10.6h4.2l-.6 5.5 6.5-6.7h-4.2l.6-5.5z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The bubble and its bolt; one hard shadow, as Hype's slides. -->
    <g transform="translate(84 78) scale(14.4)">
      <use href="#bubble" fill="{{ icon_shadow }}" transform="translate(0 .6)"/>
      <use href="#bubble" fill="url(#main)" stroke="{{ icon_edge }}" stroke-width=".21" stroke-linejoin="round"/>
      <use href="#bolt" fill="{{ icon_body }}" stroke="{{ icon_body }}" stroke-width=".34" stroke-linejoin="round"/>
    </g>
  </g>
</svg>
