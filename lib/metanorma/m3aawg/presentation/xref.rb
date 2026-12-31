require "metanorma-generic"

module Metanorma
  module M3AAWG
    module Presentation
    class Xref < Metanorma::Presentation::Xref
      def configuration
        Metanorma::M3AAWG.configuration
      end
    end
  end
end
end
