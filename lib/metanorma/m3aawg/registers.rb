# frozen_string_literal: true

require "lutaml/model"

module Metanorma
  module M3aawg
    # M3AAWG's lutaml-model register: creates the :m3aawg_document
    # context. Formerly set up in metanorma-document's register setup;
    # M3AAWG adds no substitutions over the standoc sections.
    module Registers
      module_function

      def setup
        reg = Lutaml::Model::Register.new(:m3aawg_document)
        Lutaml::Model::GlobalRegister.register(reg)
      end
    end
  end
end
