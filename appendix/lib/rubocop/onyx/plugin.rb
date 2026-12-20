# frozen_string_literal: true

require "lint_roller"

require_relative "../../onyx/appendix"

# RuboCop integration shipped with Onyx Appendix.
module RuboCop
  # Onyx DSL integration for RuboCop.
  module Onyx
    # Connects Onyx's `.orb` rules to RuboCop's plugin system.
    class Plugin < LintRoller::Plugin
      # Describes this plugin to lint_roller.
      # @return [LintRoller::About] plugin metadata
      def about
        LintRoller::About.new(
          name: "onyx-appendix",
          version: ::Onyx::Appendix::VERSION,
          homepage: "https://onyx.alef.tr",
          description: "RuboCop rules for the Onyx SVG DSL"
        )
      end

      # Reports whether this plugin supports the requested lint engine.
      # @param context [LintRoller::Context] lint engine context
      # @return [Boolean] true for RuboCop
      def supported?(context) = context.engine == :rubocop

      # Returns the RuboCop configuration bundled with this gem.
      # @param _context [LintRoller::Context] lint engine context
      # @return [LintRoller::Rules] path-backed RuboCop rules
      def rules(_context)
        LintRoller::Rules.new(
          type: :path,
          config_format: :rubocop,
          value: File.expand_path("../../../rubocop/config/default.yml", __dir__)
        )
      end
    end
  end
end
