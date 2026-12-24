require "metanorma/processor"
require "metanorma/docx"

module Metanorma
  module M3AAWG
    class Processor < Metanorma::Generic::Processor
      # :doc and :docx name one file and the compile runs output formats on
      # parallel threads; the DOCX writer's temporary file is named after the
      # output, so two writes must not overlap.
      DOCX_LOCK = Thread::Mutex.new

      # Page header, footer and logo of DOCX, worded as in the Word
      # template; the %{...} are filled by Metanorma::Docx from bibdata.
      DOCX_GROUP = "Messaging, Malware and Mobile Anti-Abuse Working Group"
      DOCX_TITLE = "%{title}%[, Version %{edition}]"
      DOCX_PAGE = {
        header: "",
        footer: "#{DOCX_TITLE}\t%{page}",
        even_header: "",
        even_footer: "\t%{page}",
        cover_footer: [
          "\tM³AAWG\t",
          "\t#{DOCX_GROUP}\t",
          "\tP.O. Box 29920 ■ San Francisco, CA 94129-0920 ■ " \
          "www.M3AAWG.org ■ info@M3AAWG.org\t",
          DOCX_TITLE,
        ],
        closing_footer: [
          "As with all M3AAWG documents that we publish, please check the " \
          "M3AAWG website (www.m3aawg.org) for updates to this paper.",
          "© %{year} copyright by the #{DOCX_GROUP} (M3AAWG)",
          "%{identifier}",
        ],
        logo: File.join(__dir__, "m3aawg-logo.jpg"),
        logo_width: 242, # points
        front_matter_numbering: nil, # one arabic sequence
      }.freeze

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
          doc: "docx", # another name for :docx: same converter, same file
          docx: "docx",
          pdf: "pdf",
        )
      end

      # Metanorma::Docx reads presentation XML: without this the compile
      # hands :docx the semantic XML, which has no fmt-* renderings.
      def use_presentation_xml(ext)
        return true if %i[doc docx].include?(ext)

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
        when :doc, :docx
          DOCX_LOCK.synchronize do
            Metanorma::Docx.convert(isodoc_node || inname, outname,
                                    **DOCX_PAGE)
          end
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
