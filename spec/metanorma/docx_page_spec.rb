# frozen_string_literal: true

require "spec_helper"
require "tmpdir"
require "zip"

# The DOCX page header, footer, page number and logo of the old Word output
# (metanorma/metanorma#1930).
RSpec.describe Metanorma::M3AAWG::Processor do
  def presentation
    <<~XML
      <metanorma xmlns="https://www.metanorma.org/ns/standoc" type="presentation">
        <bibdata type="standard">
          <title language="en" type="main">Doc title</title>
          <docidentifier primary="true" type="M3AAWG">9001:2026</docidentifier>
          <contributor><role type="publisher"/><organization>
            <name>Messaging Malware and Mobile Anti-Abuse Working Group</name><abbreviation>M3AAWG</abbreviation>
          </organization></contributor>
          <edition language="">2</edition>
          <copyright><from>2026</from><owner><organization>
            <name>Messaging Malware and Mobile Anti-Abuse Working Group</name></organization></owner></copyright>
        </bibdata>
        <sections><clause id="c" displayorder="2">
          <fmt-title id="t" depth="1">1. Scope</fmt-title><p>Text.</p>
        </clause></sections>
      </metanorma>
    XML
  end

  # The parts of the DOCX the processor writes, by name.
  def parts
    @parts ||= Dir.mktmpdir do |dir|
      out = File.join(dir, "document.docx")
      described_class.new.output(presentation, "document.xml", out, :docx, {})
      Zip::File.open(out) do |zip|
        zip.entries.to_h { |e| [e.name, e.get_input_stream(&:read)] }
      end
    end
  end

  def xml_parts(kind)
    parts.keys.grep(%r{\Aword/#{kind}\d+\.xml\z})
      .map { |name| Nokogiri::XML(parts[name]) }
  end

  # The distinct lines of all headers or footers.
  def lines(kind)
    xml_parts(kind).flat_map do |part|
      part.xpath("//w:p").map { |p| p.xpath(".//w:t").map(&:text).join }
    end.reject(&:empty?).uniq
  end

  def page_fields
    xml_parts("footer").flat_map { |p| p.xpath("//w:instrText").map(&:text) }
      .map(&:strip).uniq
  end

  it "heads the pages as the old Word output did" do
    expect(lines("header")).to be_empty
  end

  it "foots them as the old Word output did" do
    expect(lines("footer")).to contain_exactly(
      "M³AAWG", "Messaging, Malware and Mobile Anti-Abuse Working Group",
      "P.O. Box 29920 ■ San Francisco, CA 94129-0920 ■ www.M3AAWG.org ■ " \
      "info@M3AAWG.org",
      "Doc title, Version 2"
    )
  end

  # The old template held a closing page with the website notice, but no old
  # document ever created it.
  it "adds no page after the document" do
    document = Nokogiri::XML(parts["word/document.xml"])

    expect(document.xpath("//w:sectPr").size).to eq 1
  end

  it "numbers the pages in the footer" do
    expect(page_fields).to eq ["PAGE"]
  end

  it "mirrors the footer of even pages" do
    settings = Nokogiri::XML(parts["word/settings.xml"])

    expect(settings.xpath("//w:evenAndOddHeaders").size).to eq 1
  end

  it "puts the M3AAWG logo on the cover" do
    document = Nokogiri::XML(parts["word/document.xml"])
    logo = parts.keys.grep(%r{\Aword/media/docx-cover-logo})

    expect([logo.size, document.xpath("//*[local-name() = 'blip']").size])
      .to eq [1, 1]
  end

  it "packages the logo in the gem" do
    gemspec = File.expand_path("../../metanorma-m3aawg.gemspec", __dir__)

    expect(Gem::Specification.load(gemspec).files)
      .to include "lib/metanorma/m3aawg/m3aawg-logo.jpg"
  end
end
