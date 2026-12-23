require "metanorma/processor"
require "metanorma/docx"

module Metanorma
  module M3AAWG
    class Processor < Metanorma::Generic::Processor
      def configuration
        Metanorma::M3AAWG.configuration
      end

      def initialize # rubocop:disable Lint/MissingSuper
        @short = %i[m3aawg]
        @input_format = :asciidoc
        @asciidoctor_backend = :m3aawg
      end

      def output_formats
        super.merge(
          html: "html",
          doc: "doc",
          docx: "docx",
          pdf: "pdf",
        )
      end

      # Metanorma::Docx reads presentation XML: without this the compile
      # hands :docx the semantic XML, which has no fmt-* renderings.
      def use_presentation_xml(ext)
        return true if ext == :docx

        super
      end

      def fonts_manifest
        {
          "Arial" => nil,
          "Cambria Math" => nil,
          "Courier New" => nil,
          "EB Garamond 12" => nil,
          "Overpass" => nil,
          "Space Mono" => nil,
        }
      end

      def version
        "Metanorma::M3AAWG #{Metanorma::M3AAWG::VERSION}"
      end

      def output(isodoc_node, inname, outname, format, options = {})
        case format
        when :html
          fonts = { body: options[:bodyfont], header: options[:headerfont],
                    monospace: options[:monospacefont] }.compact
          Metanorma::Core::Isodoc.create(
            :m3aawg, presxml: false, html_engine: :document,
                  lang: options[:language] || "en",
                  script: options[:script] || "Latn",
                  fonts: fonts.empty? ? nil : fonts
          ).convert(inname, isodoc_node, nil, outname)
        when :doc
          IsoDoc::M3AAWG::WordConvert.new(options)
            .convert(inname, isodoc_node, nil, outname)
        when :docx
          # Shared core DOCX converter; :doc stays on the legacy WordConvert.
          Metanorma::Docx.convert(isodoc_node || inname, outname)
        when :pdf
          IsoDoc::M3AAWG::PdfConvert.new(options)
            .convert(inname, isodoc_node, nil, outname)
        when :presentation
          IsoDoc::M3AAWG::PresentationXMLConvert.new(options)
            .convert(inname, isodoc_node, nil, outname)
        else
          super
        end
      end
    end
  end
end
