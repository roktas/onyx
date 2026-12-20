# frozen_string_literal: true

if ENV["COVERAGE"] == "1"
  require "simplecov"

  SimpleCov.start
end

require "minitest/autorun"
require "minitest/mock"
require "minitest/reporters"
require "minitest/focus"

require "onyx/function"

Minitest::Reporters.use!([Minitest::Reporters::SpecReporter.new])
