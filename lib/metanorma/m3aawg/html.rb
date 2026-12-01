# frozen_string_literal: true

require "metanorma/iso/html"

module Metanorma
  module M3aawg
    # HTML format slice for the flavor: the renderer, registered with
    # the harness from m3aawg/document.rb. Renders iso-style; the M3AAWG
    # root uses the shared standoc sections.
    module Html
      autoload :Renderer, "#{__dir__}/html/renderer"

      # The flavor's full theme directory: theme.yaml under
      # themes/m3aawg/. Palette keys not declared here inherit from the
      # parent theme through the extends chain.
      THEME_DIR = File.expand_path("themes/m3aawg", __dir__).freeze
    end
  end
end
