# frozen_string_literal: true

require "bundler/setup"
require "nokogiri"
require "metanorma/m3aawg/document"
require "metanorma/m3aawg/html"
require "metanorma/html/generator"

RSpec.describe "Metanorma::M3aawg::Html::Renderer cover" do
  def cover(edition: nil, updated: "2018-10-31T00:00:00Z")
    model = Metanorma::M3aawg::Document::Root.from_xml(<<~XML)
      <metanorma xmlns="https://www.metanorma.org/ns/standoc"
                 type="presentation" flavor="m3aawg">
        <bibdata type="standard"><title>M3AAWG Test</title>
          <date type="updated"><on>#{updated}</on></date>
          #{edition}
          <language current="true">en</language>
        </bibdata>
        <sections/>
      </metanorma>
    XML
    html = Metanorma::Html::Generator.generate(model)
    Nokogiri::HTML(html).at(".title-section")
  end

  it "dates the document by month and year" do
    page = cover

    expect(page.at(".coverpage-date.date-updated").text)
      .to eq("Updated: October 2018")
  end

  it "formats a timestamp with a negative UTC offset by month and year" do
    page = cover(updated: "2018-10-31T00:00:00-07:00")

    expect(page.at(".coverpage-date.date-updated").text)
      .to eq("Updated: October 2018")
  end

  it "shows the edition as a version on its own line" do
    page = cover(edition: "<edition>1</edition>")

    expect(page.at(".coverpage-edition")&.text).to eq("Version 1")
  end

  it "omits the version line without an edition" do
    expect(cover.at(".coverpage-edition")).to be_nil
  end
end
