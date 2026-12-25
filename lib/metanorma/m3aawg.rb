require "metanorma"
require "metanorma-generic"
require "metanorma/m3aawg/processor"

module Metanorma
  module M3AAWG

    class Configuration < Metanorma::Generic::Configuration
    end

    class << self
      extend Forwardable

      # The flavor configuration lives on the current Ractor's Context, not
      # in a module ivar, so a worker Ractor never reads main-Ractor state.
      def configuration
        configs = Metanorma::Context.current.fetch(:flavor_configurations) { {} }
        configs[self] ||= Configuration.new
      end

      def configuration=(config)
        configs = Metanorma::Context.current.fetch(:flavor_configurations) { {} }
        configs[self] = config
      end

      Configuration::CONFIG_ATTRS.each do |attr_name|
        def_delegator :configuration, attr_name
      end

      def configure
        yield(configuration)
      end
    end

    configure {}
  end
end
Metanorma::Registry.instance.register(Metanorma::M3AAWG::Processor)

# Registry styling: the flavor owns its index theme, registered
# programmatically with the metanorma-document theme system
# (metanorma-document#219: the engine carries no brand themes).
begin
  require "metanorma/html"
  Metanorma::Html::Theme.register_themes_dir(
    File.expand_path("m3aawg/themes", __dir__),
  )
rescue LoadError
  # metanorma-document unavailable; registry styling inert
end

