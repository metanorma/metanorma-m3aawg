require "asciidoctor" unless defined? Asciidoctor::Converter
require_relative "metanorma/m3aawg/converter"
require_relative "metanorma/m3aawg/pdf_convert"
require_relative "metanorma/m3aawg/presentation/presentation_xml_convert"
require_relative "metanorma/m3aawg/version"
require "metanorma"

if defined? Metanorma::Registry
  require_relative "metanorma/m3aawg"
  require_relative "metanorma/m3aawg/document"
  Metanorma::Registry.instance.register(Metanorma::M3AAWG::Processor)
end
