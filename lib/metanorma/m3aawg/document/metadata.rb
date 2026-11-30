# frozen_string_literal: true

module Metanorma
  module M3aawg::Document
    module Metadata
      autoload :M3aawgBibDataExtensionType,
               "#{__dir__}/metadata/m3aawg_bib_data_extension_type"
      autoload :M3aawgBibliographicItem,
               "#{__dir__}/metadata/m3aawg_bibliographic_item"
    end
  end
end
