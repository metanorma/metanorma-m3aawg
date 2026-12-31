module Metanorma
  module M3AAWG
    class I18n < Metanorma::Generic::I18n
      def configuration
        Metanorma::M3AAWG.configuration
      end
    end
  end
end
