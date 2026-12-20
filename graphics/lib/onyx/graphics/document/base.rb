# frozen_string_literal: true

module Onyx
  module Graphics
    module Document
      # Abstract common document layer with the profile-independent DSL mixture set. It is not registered as a
      # selectable profile. Advanced extensions can target this class through {Onyx::Graphics::Mixtures.mixin}. This
      # changes every descendant profile process-wide. Subclass it first to keep an extension scoped.
      class Base < Proto
        document nil, register: false

        mixture :Call
        mixture :Duplicate
        mixture :Export
        mixture :Identify
        mixture :Imprint
        mixture :Include
        mixture :Lint
        mixture :Save
        mixture :Tile
        mixture :Transform
        mixture :Underscore
        mixture :Validate

        # Runs pre-render validation and lint checks.
        # @param options [Hash] pre-render options
        # @option options [Boolean] :validate run SVG standard validation
        # @option options [Boolean] :lint run document lint checks
        # @return [void]
        # @raise [Onyx::ValidationError] when validation fails
        # @raise [Onyx::Graphics::LintError] when linting fails
        def PreRender(**options)
          self.Validate() if options[:validate]
          self.Lint() if options[:lint]
        end
      end
    end
  end
end
