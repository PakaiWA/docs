# Fix for middleman-sprockets under Sprockets 4
# In Sprockets 4, passing "stylesheets/screen.css.scss" to environment[] returns the raw SCSS string
# instead of compiling it to CSS. Stripping the template extension (.scss/.sass) allows Sprockets
# to resolve the asset through its transformer pipeline and compile SCSS to CSS properly.

require 'middleman-sprockets/extension'

module FixMiddlemanSprockets
  def generate_resource(path, source_file, sprockets_path)
    clean_path = sprockets_path.sub(/\.(scss|sass)$/, '')
    super(path, source_file, clean_path)
  end
end

Middleman::Sprockets::Extension.prepend(FixMiddlemanSprockets)
