# frozen_string_literal: true

source "https://rubygems.org"

ruby ">= 4.0.0"

group :onyx do
  gem "onyx-appendix", path: "appendix"
  gem "onyx-derender", path: "derender"
  gem "onyx-function", path: "function"
  gem "onyx-geometry", path: "geometry"
  gem "onyx-graphics", path: "graphics"
  gem "onyx-showcase", path: "showcase"
  gem "onyx-standard", path: "standard"
  gem "onyx-sundries", path: "sundries"

  gem "onyx-toplevel", path: "toplevel", require: "onyx/toplevel"
end

group :test, :development do
  gem "bigdecimal"
  gem "cairo"
  gem "hexapdf", "~> 1.5"
  gem "minitest", "~> 6.1"
  gem "minitest-focus", "~> 1.4"
  gem "minitest-mock", "~> 5.27"
  gem "minitest-reporters", "~> 1.7"
  gem "rake"
  gem "rsvg2", ">= 4.3.6"
  gem "simplecov", "~> 1.3"
end

group :development do
  gem "irb"
  gem "rubocop-md"
  gem "rubocop-packaging"
  gem "rubocop-rake"
  gem "rubocop-rubyfmt", "0.1.2"
  gem "yard", "~> 0.9"
end
