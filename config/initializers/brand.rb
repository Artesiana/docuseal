# frozen_string_literal: true

# Artesiana: Erscheinungsbild für Lengermann & Hoffmann (angelehnt an das TelefonCockpit).
# Die Werte lassen sich je Installation über Umgebungsvariablen ändern.
module Brand
  COMPANY = ENV.fetch('BRAND_COMPANY', 'Lengermann & Hoffmann')
  PRODUCT = ENV.fetch('BRAND_PRODUCT', 'Unterschriften')
  TITLE = "#{PRODUCT} · #{COMPANY}".freeze
  # AGPL-3.0 §13: Quellcode dieser angepassten Fassung.
  SOURCE_URL = ENV.fetch('BRAND_SOURCE_URL', 'https://github.com/Artesiana/docuseal/tree/lengermann-hoffmann')
  NAVY = '#062e5a'
end
