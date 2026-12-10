# When adding new locales, they must be appended to the end of the list or else the section :languages enum will be messed up.
I18n.available_locales = %i[en ru it de fr es pt-br nl hy uk hi tr ro cs sv pl bg fa el ko en-au]
I18n.enforce_available_locales = true
I18n.default_locale = :en

published_locales = ENV['PUBLISHED_LOCALES'] ? ENV['PUBLISHED_LOCALES'].split(',').map(&:strip).map(&:to_sym) : []
published_locales = %i[en ru it] if Rails.env.development? && published_locales.empty?
Rails.configuration.published_locales = published_locales & I18n.available_locales

# Every language SahajCloud defines (SahajCloud src/lib/locales/index.ts), spelled as it
# spells them. The map page answers in each, under /<code>/map, published here or not:
# SahajCloud links a language a host site has no map page in to that page
# (sydevs/SahajAtlasWeb#667). English is the unprefixed /map.
Rails.configuration.atlas_locales = %w[es de it fr ru ro cs uk el hy pl pt-BR fa bg tr en-AU hu nl kn fi]

Rails.configuration.admin_locales = %i[en cs es fr it ro ru uk de en-au]

Globalize.fallbacks = nil
