# frozen_string_literal: true

require "rubocop/cop/style/string_literals"

module RuboCop
  module Cop
    module Onyx
      # Uses double-quoted strings consistently in Onyx DSL source.
      class StringLiterals < Style::StringLiterals
      end
    end
  end
end
