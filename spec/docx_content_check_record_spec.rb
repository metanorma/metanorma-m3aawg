RSpec.describe "docs/docx_content_check.adoc" do
  let(:path) { File.expand_path("../docs/docx_content_check.adoc", __dir__) }
  let(:fixture) do
    File.read(File.expand_path(
                "fixtures/m3aawg/policy/document.presentation.xml", __dir__,
              ))
  end

  it "records the content-check losses for the M3AAWG sample" do
    expect(File.exist?(path)).to be true
    text = File.read(path)
    expect(text).to include("paragraphs", "18/21", "boilerplate")
  end

  it "lists only paragraph ids that exist in the fixture" do
    ids = File.read(path).scan(/`(_[0-9a-f-]{36}|boilerplate-name)`/).flatten
    expect(ids.size).to eq 4
    ids.each { |id| expect(fixture).to include(%(id="#{id}")) }
  end
end
