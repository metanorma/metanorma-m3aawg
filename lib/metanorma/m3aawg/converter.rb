require "metanorma/standoc"
require "metanorma/generic/converter"
require "metanorma/generic/cleanup"
require "metanorma/generic/validate"

module Metanorma
  module M3AAWG
    class Converter < Metanorma::Generic::Converter
      XML_ROOT_TAG = "m3aawg-standard".freeze
      XML_NAMESPACE = "https://www.metanorma.org/ns/m3aawg".freeze

      register_for "m3aawg"

      # The standoc base derives <Namespace>::Cleanup/Validate from the
      # converter's class name; M3AAWG defines neither.
      def cleanup_class
        Metanorma::Generic::Cleanup
      end

      def validate_class
        Metanorma::Generic::Validate
      end

      def metadata_committee(node, xml)
        return unless node.attr("technical-committee")

        xml.editorialgroup do |a|
          a.committee node.attr("technical-committee"),
                      **attr_code(type: node.attr("technical-committee-type"))
          i = 2
          while node.attr("technical-committee_#{i}")
            a.committee node.attr("technical-committee_#{i}"),
                        **attr_code(type: node.attr("technical-committee-type_#{i}"))
            i += 1
          end
        end
      end

      def configuration
        Metanorma::M3AAWG.configuration
      end

      def makexml(node)
        @draft = node.attributes.has_key?("draft")
        super
      end

      def outputs(node, ret)
        File.open("#{@filename}.xml", "w:UTF-8") { |f| f.write(ret) }
        presentation_xml_converter(node).convert("#{@filename}.xml")
        html_converter(node).convert("#{@filename}.presentation.xml", nil,
                                     false, "#{@filename}.html")
        doc_converter(node).convert("#{@filename}.presentation.xml", nil,
                                    false, "#{@filename}.doc")
        pdf_converter(node)&.convert("#{@filename}.presentation.xml", nil,
                                     false, "#{@filename}.pdf")
      end

      def sections_cleanup(xml)
        super
        xml.xpath("//*[@inline-header]").each do |h|
          h.delete("inline-header")
        end
      end

      def presentation_xml_converter(node)
        IsoDoc::M3AAWG::PresentationXMLConvert.new(html_extract_attributes(node))
      end

      # HTML comes from the document-model engine (metanorma-core); the old
      # IsoDoc HTML converter is removed.
      def html_converter(node)
        Metanorma::Core::Isodoc.create(
          :m3aawg, presxml: false, html_engine: :document,
                lang: node&.attr("language") || "en",
                script: (node && html_extract_attributes(node)[:script]) ||
                  "Latn",
                fonts: document_fonts(node)
        )
      end

      def doc_converter(node)
        IsoDoc::M3AAWG::WordConvert.new(doc_extract_attributes(node))
      end

      def pdf_converter(node)
        return nil if node.attr("no-pdf")

        IsoDoc::M3AAWG::PdfConvert.new(pdf_extract_attributes(node))
      end
    end
  end
end
