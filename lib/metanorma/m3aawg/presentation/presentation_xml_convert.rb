require_relative "init"
require "metanorma-generic"
require "metanorma/presentation"

module Metanorma
  module M3AAWG
    module Presentation
    class XMLConvert < Metanorma::Generic::PresentationXMLConvert

      def presentation_xml_converter
        self.class.new(language: @lang, script: @script)
      end
      def configuration
        Metanorma::M3AAWG.configuration
      end

      include Init
    end
  end
end
end
