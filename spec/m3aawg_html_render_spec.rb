# frozen_string_literal: true

# Self-contained: avoids the gem spec_helper's heavier requires.
require "bundler/setup"
require "metanorma/m3aawg/document"
require "metanorma/m3aawg/html"
require "metanorma/html/generator"

# The renderer registration contract: the M3AAWG root must dispatch — an
# unregistered root renders reader chrome with no document body.
RSpec.describe "Metanorma::M3aawg::Html::Renderer" do
  let(:xml) do
    <<~XML
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" \
type="presentation" flavor="m3aawg">
        <bibdata type="standard"><title>M3AAWG Test</title></bibdata>
        <sections><clause id="_c1" obligation="normative">
          <title>Scope</title><p id="_p1">The scope.</p>
        </clause></sections>
      </metanorma>
    XML
  end

  it "renders the M3AAWG root to a document body, not an empty shell" do
    model = Metanorma::M3aawg::Document::Root.from_xml(xml)
    html = Metanorma::Html::Generator.generate(model)
    page = Nokogiri::HTML(html)
    page.css("header, nav, .header-actions, button, kbd").remove

    expect(page.css("p").size).to be >= 1,
                                  "document body rendered no content (root dispatch missing)"
    expect(page.at("body").text).to include("The scope.")
  end

  # The flavor identity is m3aawg end to end: the registration feeds
  # flavor_name, which feeds Theme.load — a stale flavor name here
  # raises "Unknown HTML theme" (metanorma-iso#1918).
  it "renders through the m3aawg theme resolved from the flavor name" do
    entry = Metanorma::Core::Flavors.find(:m3aawg)
    expect(entry).not_to be_nil
    expect(entry.renderers[:html].call(nil)).to eq(Metanorma::M3aawg::Html::Renderer)

    model = Metanorma::M3aawg::Document::Root.from_xml(xml)
    html = entry.renderers[:html].call(model)
                      .new.generate_full_document(model)
    # The m3aawg theme primary flows into the emitted CSS: Theme.load
    # resolved the renamed identity, cover included, no raise.
    expect(html).to include("#69C5DC")
  end
end
