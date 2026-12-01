# frozen_string_literal: true

require "bundler/setup"
require "metanorma/document"
require "metanorma-m3aawg"
require "metanorma/m3aawg/html"

RSpec.describe Metanorma::M3aawg::Html::Renderer do
  let(:themes_dir) do
    File.expand_path("../../../lib/metanorma/m3aawg/themes", __dir__)
  end
  let(:theme_dir) { Metanorma::M3aawg::Html::THEME_DIR }
  let(:engine_dir) do
    File.join(Metanorma::Html::Theme::THEMES_DIR, "m3aawg")
  end

  it "points THEME_DIR at this gem's themes/m3aawg copy" do
    expect(theme_dir).to eq(File.join(themes_dir, "m3aawg"))
  end

  it "carries the theme.yaml of the theme dir" do
    expect(File.file?(File.join(theme_dir, "theme.yaml"))).to be(true)
  end

  it "loads via the harness's theme-dir override path" do
    theme = Metanorma::Html::Theme.from_theme_dir(theme_dir)
    expect(theme.theme_dir).to eq(theme_dir)
  end

  it "resolves Theme.load(:m3aawg) to the gem's registered copy" do
    expect(Metanorma::Html::Theme.load(:m3aawg).theme_dir).to eq(theme_dir)
  end

  it "defaults the renderer away from the engine's data/themes copy" do
    expect(described_class.new.resolve_theme.theme_dir).to eq(theme_dir)
    expect(described_class.new.resolve_theme.theme_dir).not_to eq(engine_dir)
  end
end
