require_relative "presentation/base_convert"
require "metanorma/output"

module Metanorma
  module M3AAWG

    # A {Converter} implementation that generates HTML output, and a document
    # schema encapsulation of the document for validation
    #
    class PdfConvert < ::Metanorma::Output::XslfoConvert
      def presentation_xml_converter
        Presentation::XMLConvert.new(language: @lang, script: @script)
      end

      def initialize(options)
        @libdir = File.expand_path("../../isodoc/m3aawg", __dir__)
        super
      end

      def pdf_stylesheet(docxml)
        "m3aawg.report.xsl"
      end
    end
  end
end

