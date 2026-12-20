# frozen_string_literal: true

require "onyx/function"

module Onyx
  module Toplevel
    # Promotes the canonical function helper namespace as `F` in the full top-level DSL.
    #
    # @example Use helper functions inside script mode
    #   SVG do
    #     text F.pluralize("axis")
    #   end
    # @see Onyx::Function
    promote Onyx::Function, :F
  end
end
