# frozen_string_literal: true

require "metanorma/standoc"
require "metanorma/iso/document"
# Forward-declare parent namespace so this file is safe to require
# directly (without first requiring metanorma/m3aawg.rb).
module Metanorma
  module M3aawg
  end
end


module Metanorma
  module M3aawg::Document
    autoload :Metadata, "metanorma/m3aawg/document/metadata"
    autoload :Root, "metanorma/m3aawg/document/root"
  end
end


require_relative "registers"

Metanorma::M3aawg::Registers.setup

require "metanorma-core"

# OCP adoption: ONE registration in the metanorma-core flavor table
# (metanorma-core#18). Lazy: the table exists only on the flavor-table
# line of metanorma-core; skip silently on resolutions without it.
if defined?(Metanorma::Core::Flavors)
  Metanorma::Core::Flavors.register(Metanorma::Core::Flavor.new(
                                      name: :m3aawg,
                                      gem: "metanorma-m3aawg",
                                      model_root: Metanorma::M3aawg::Document::Root,
                                      pubid_module: nil,
                                      renderers: { html: lambda do |_document, **_options|
                                        require "metanorma/m3aawg/html"
                                        Metanorma::M3aawg::Html::Renderer
                                      end },
                                    ))
end
