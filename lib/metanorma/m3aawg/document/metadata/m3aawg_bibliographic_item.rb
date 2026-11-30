# frozen_string_literal: true

module Metanorma
  module M3aawg::Document
    module Metadata
      class M3aawgBibliographicItem < Metanorma::Iso::Document::Metadata::IsoBibliographicItem
        attribute :ext, M3aawgBibDataExtensionType

        xml do
          element "bibdata"
        end
      end
    end
  end
end
