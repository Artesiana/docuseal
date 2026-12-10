module.exports = {
  future: {
    hoverOnlyWhenSupported: true
  },
  plugins: [
    require('daisyui')
  ],
  daisyui: {
    themes: [
      {
        docuseal: {
          // Artesiana: Farben und Formen wie im TelefonCockpit (Lengermann & Hoffmann).
          'color-scheme': 'light',
          primary: '#dbe5f1',
          'primary-content': '#062e5a',
          secondary: '#6095ed',
          accent: '#6095ed',
          neutral: '#062e5a',
          'neutral-content': '#ffffff',
          'base-100': '#f5f8fc',
          'base-200': '#eaf0f8',
          'base-300': '#dbe5f1',
          'base-content': '#10263f',
          info: '#476caa',
          success: '#2f8268',
          warning: '#c98932',
          error: '#a94e54',
          '--rounded-box': '1rem',
          '--rounded-btn': '0.5rem',
          '--rounded-badge': '0.75rem',
          '--btn-text-case': 'none',
          '--tab-border': '2px',
          '--tab-radius': '.5rem'
        }
      }
    ]
  }
}
