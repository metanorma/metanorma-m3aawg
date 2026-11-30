# frozen_string_literal: true

require "spec_helper"

require "kaleidl"

RSpec.describe "the metanorma-m3aawg LADL label-style profile" do
  let(:profile_path) do
    File.expand_path("../../lib/metanorma/m3aawg/label_style.lml", __dir__)
  end

  it "loads through Kaleidl.load_profile" do
    profile = Kaleidl.load_profile(profile_path)
    expect(profile).to be_a(Kaleidl::Profile)
    expect(profile.style.name).to eq("M3aawg Label Style")
    expect(profile.labeller_names).not_to be_empty
  end

  it "renders the m3aawg annex vocabulary through the flavor i18n delta" do
    profile = Kaleidl.load_profile(profile_path)
    tree = Kaleidl::ContentElement.new(id: "doc", type: "document",
      label_context: "DocumentContext", children: [
        Kaleidl::ContentElement.new(id: "a1", type: "annex",
          label_context: "AnnexContext"),
      ])
    # lib/isodoc/m3aawg/i18n-en.yaml carries the single vocab override
    labels = { "annex" => "Appendix" }
    result = Kaleidl::Runtime::Engine.new(profile, labels: labels).label(tree)
    expect(result.labels_by_element_id["a1"].value).to eq("Appendix A")
  end
end
