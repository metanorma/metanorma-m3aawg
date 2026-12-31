source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}" }

gemspec

# Metanorma::Docx is not in a metanorma release yet (3.6.14 lacks it):
# metanorma/metanorma#1930
gem "metanorma", github: "metanorma/metanorma", branch: "main"
gem "metanorma-iso", github: "metanorma/metanorma-iso", branch: "main"
gem "kaleidl", "~> 0.1"
gem "sassc-embedded", "~> 1.80"

# lutaml-model and lutaml both define Lutaml::Model; loading both crashes
# (unknown keyword: :lml_export in Lutaml::Vformat). metanorma-plugin-lutaml
# < 0.7.110 and ea < 0.6.201 still pull lutaml-model, and Bundler backtracks
# to them rather than pinning rubyzip/sqlite3 to the ranges ea requires.
# Floor both at the releases that use lutaml directly.
gem "metanorma-plugin-lutaml", ">= 0.7.110"
gem "ea", ">= 0.6.201"

# plugins required by the shared rubocop config (riboseinc/oss-guides)
gem "rubocop-performance"

# Spec-only: the suite parses rendered HTML/XML and DOCX parts with Nokogiri;
# not a runtime dependency (it no longer arrives via isodoc).
gem "nokogiri", "~> 1.19"
