# frozen_string_literal: true

if ENV["COVERAGE"] == "1"
  require "simplecov"

  SimpleCov.start
end

require "minitest/autorun"
require "minitest/reporters"
require "minitest/focus"

require "onyx/toplevel"

Minitest::Test.include(Onyx)

Minitest::Reporters.use!([Minitest::Reporters::SpecReporter.new])
