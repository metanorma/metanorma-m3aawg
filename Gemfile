source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}" }

gemspec

# Metanorma::Docx is not in a metanorma release yet (3.6.14 lacks it):
# metanorma/metanorma#1930
gem "metanorma", github: "metanorma/metanorma", branch: "main"
gem "metanorma-iso", github: "metanorma/metanorma-iso", branch: "main"
gem "kaleidl", "~> 0.1"
gem "sassc-embedded", "~> 1.80"

# plugins required by the shared rubocop config (riboseinc/oss-guides)
gem "rubocop-performance"
gem "nokogiri", "~> 1.19"
