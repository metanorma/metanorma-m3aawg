require "spec_helper"
require "fileutils"
require "json"

RSpec.describe Metanorma::M3AAWG do
  def diagnostics_messages
    JSON.parse(File.read("test.diagnostics.json"))["diagnostics"]
      .map { |d| d["message"] }.join("\n")
  end

  context "when xref_error.adoc compilation" do
    let(:report) { "spec/assets/xref_error.diagnostics.json" }

    around do |example|
      FileUtils.rm_f report
      FileUtils.rm_f "xref_error.xml.abort"
      example.run
    ensure
      FileUtils.rm_f "xref_error.xml.abort"
      Dir["spec/assets/xref_error*"].each do |file|
        next if file.match?(/adoc$/)

        FileUtils.rm_f(file)
      end
    end

    it "reports the unresolved reference and fails the build" do
      mock_pdf
      expect(File).not_to exist(report)
      expect do
        Metanorma::Compile.new.compile("spec/assets/xref_error.adoc",
                                       type: "m3aawg", install_fonts: false)
      end.to raise_error(SystemExit) { |error| expect(error.status).to eq(1) }

      expect(File).to exist(report)
      diagnostics = JSON.parse(File.read(report)).fetch("diagnostics")
      expect(diagnostics).to include(
        a_hash_including(
          "rule_id" => "STANDOC_75",
          "policy" => "error",
          "message" => "Unresolved cross-reference target(s): a",
        ),
      )
    end
  end

  it "Warns of illegal doctype" do
    FileUtils.rm_f "test.diagnostics.json"
    Asciidoctor.convert(<<~"INPUT", backend: :m3aawg, header_footer: true)
      = Document title
      Author
      :docfile: test.adoc
      :nodoc:
      :no-isobib:
      :doctype: pizza

      text
    INPUT
    expect(diagnostics_messages)
      .to include "pizza is not a legal document type"
  end

  it "Warns of illegal status" do
    FileUtils.rm_f "test.diagnostics.json"
    Asciidoctor.convert(<<~"INPUT", backend: :m3aawg, header_footer: true)
      = Document title
      Author
      :docfile: test.adoc
      :nodoc:
      :no-isobib:
      :status: pizza

      text
    INPUT
    expect(diagnostics_messages)
      .to include "pizza is not a recognised status"
  end
end
