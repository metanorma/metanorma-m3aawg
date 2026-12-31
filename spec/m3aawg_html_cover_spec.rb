# frozen_string_literal: true

require "bundler/setup"
require "nokogiri"
require "metanorma/m3aawg/document"
require "metanorma/m3aawg/html"
require "metanorma/html/generator"

RSpec.describe "Metanorma::M3aawg::Html::Renderer cover" do
  it "dates the document by month and year" do
    model = Metanorma::M3aawg::Document::Root.from_xml(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" \
type="presentation" flavor="m3aawg">
        <bibdata type="standard"><title>M3AAWG Test</title>
          <date type="updated"><on>2018-10-31T00:00:00Z</on></date>
          <language current="true">en</language>
        </bibdata>
        <sections/>
      </metanorma>
    XML
    page = Nokogiri::HTML(Metanorma::Html::Generator.generate(model))

    expect(page.at(".coverpage-date.date-updated").text)
      .to eq("Updated: October 2018")
  end
end
