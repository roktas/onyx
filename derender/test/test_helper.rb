# frozen_string_literal: true

if ENV["COVERAGE"] == "1"
  require "simplecov"

  SimpleCov.start
end

require "minitest/autorun"
require "minitest/mock"
require "minitest/reporters"
require "minitest/focus"

require "onyx/derender"
require "onyx/graphics"

Minitest::Test.include(Onyx::Graphics)
Minitest::Test.const_set(
  :SVG,
  Module.new { def self.Document(*, **, &) = Onyx::Graphics.document(*, **, &) }
)

Minitest::Reporters.use!([Minitest::Reporters::SpecReporter.new])
