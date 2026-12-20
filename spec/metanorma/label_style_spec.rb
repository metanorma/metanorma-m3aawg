# frozen_string_literal: true

require "spec_helper"

require "kaleidl"

RSpec.describe "the metanorma-m3aawg LADL label-style profile" do
  let(:profile_path) do
    File.expand_path("../../lib/metanorma/m3aawg/label_style.lml", __dir__)
  end

  it "loads through Kaleidl.load_profile" do
    profile = Kaleidl.load_profile(profile_path).to_h
    style = profile["instances"].find { |i| i["type"] == "LabelStyle" }
    expect(style["properties"]["name"]).to eq("M3aawg Label Style")
    expect(style["properties"]["labellers"]).not_to be_empty
  end

  it "renders the m3aawg annex vocabulary through the flavor i18n delta" do
    profile = Kaleidl.load_profile(profile_path).to_h
    tree = {
      "id" => "doc", "type" => "document", "context" => "DocumentContext",
      "children" => [
        { "id" => "a1", "type" => "annex", "context" => "AnnexContext",
          "children" => [] },
      ]
    }
    # lib/isodoc/m3aawg/i18n-en.yaml carries the single vocab override
    labels = { "annex" => "Appendix" }
    result = Kaleidl::Engine.new(profile, labels).label(tree)
    expect(result.labels_by_element_id["a1"].value).to eq("Appendix A")
  end
end
