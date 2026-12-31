require "metanorma/presentation"
require "metanorma/generic/init"
require_relative "base_convert"
require_relative "metadata"
require_relative "xref"
require_relative "../i18n"

module Metanorma
  module M3AAWG
    module Presentation
    module Init
      def metadata_init(lang, script, locale, labels)
        @meta = Metadata.new(lang, script, locale, labels)
      end

      def xref_init(lang, script, _klass, labels, options)
        @xrefs = Xref.new(lang, script, xref_host(lang, script), labels,
                          options)
      end

      def xref_host(lang, script)
        XrefHost.new(language: lang, script: script)
      end

      def i18n_init(lang, script, locale, i18nyaml = nil)
        @i18n = I18n.new(lang, script, locale: locale,
                                       i18nyaml: i18nyaml || @i18nyaml)
      end
    end

    # Xref host: the M3AAWG converter behaviour without an output format
    class XrefHost < Metanorma::Generic::XrefHost
      include BaseRender
      include Init
    end
  end
end
end
