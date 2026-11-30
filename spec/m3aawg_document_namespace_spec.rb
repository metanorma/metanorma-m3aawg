# frozen_string_literal: true

# Self-contained: avoids pulling in the gem's full spec_helper (which
# may load unrelated code with pre-existing pubid-* dependency issues).
require "bundler/setup"
require "metanorma/m3aawg/document"

RSpec.describe "Metanorma::M3aawg::Document namespace" do
  describe "canonical namespace" do
    it "exposes Metanorma::M3aawg::Document as a Module" do
      expect(Metanorma::M3aawg::Document).to be_a(Module)
    end

    it "exposes Root with the canonical name" do
      expect(Metanorma::M3aawg::Document::Root.name)
        .to eq("Metanorma::M3aawg::Document::Root")
    end

    it "Root is a lutaml Serializable" do
      expect(Metanorma::M3aawg::Document::Root < Lutaml::Model::Serializable).to be(true)
    end
  end

  describe "parent namespace" do
    it "Metanorma::Standoc::Document is available" do
      expect(Metanorma::Standoc::Document).to be_a(Module)
    end

    it "Metanorma::StandardDocument alias is available" do
      expect(Metanorma::StandardDocument).to eq(Metanorma::Standoc::Document)
    end
  end
end
