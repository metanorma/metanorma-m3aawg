require "spec_helper"
require "fileutils"
require "json"

RSpec.describe Metanorma::M3AAWG do
  def diagnostics_messages
    JSON.parse(File.read("test.diagnostics.json"))["diagnostics"]
      .map { |d| d["message"] }.join("\n")
  end

  context "when xref_error.adoc compilation" do
    around do |example|
      FileUtils.rm_f "spec/assets/xref_error.err.html"
      example.run
      Dir["spec/assets/xref_error*"].each do |file|
        next if file.match?(/adoc$/)

        FileUtils.rm_f(file)
      end
    end

    it "generates error file" do
      expect do
        mock_pdf
        Metanorma::Compile
          .new
          .compile("spec/assets/xref_error.adoc", type: "m3aawg",
                   install_fonts: false)
      end.to(change { File.exist?("spec/assets/xref_error.err.html") }
              .from(false).to(true))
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
