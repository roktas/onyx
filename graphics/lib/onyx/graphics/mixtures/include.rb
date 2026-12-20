# frozen_string_literal: true

module Onyx
  module Graphics
    module Mixtures
      # DSL helpers for including derendered SVG/XML fragments.
      #
      # @!method Include(file, id, omit: nil)
      #   Includes a derendered node matching an id.
      #   SVG/XML content is treated as data and is not evaluated as Ruby source.
      #   @example Import a fragment without editor ids and inline styles
      #     Onyx::Graphics.SVG do
      #       Include "badge.svg", "mark", omit: %i[id style]
      #     end
      #   @param file [String] source SVG/XML file
      #   @param id [String, Symbol] source node id
      #   @param omit [String, Symbol, Array<String, Symbol>, nil] exact attribute name or names omitted from the selected
      #     subtree after id selection
      #   @return [Onyx::Graphics::Element, nil] included element, or nil when it produces no graphics output
      #   @raise [Onyx::ArgumentError] when the file is absent or XML content is malformed, rootless, or lacks the id
      #   @raise [SystemCallError] when the file cannot be read
      #   @raise [Onyx::MissingComponentError] when onyx/derender is unavailable
      # @!method IncludeChildren(file, id, omit: nil)
      #   Includes the children of a derendered node matching an id.
      #   SVG/XML content is treated as data and is not evaluated as Ruby source.
      #   @param file [String] source SVG/XML file
      #   @param id [String, Symbol] source node id
      #   @param omit [String, Symbol, Array<String, Symbol>, nil] exact attribute name or names omitted from the selected
      #     subtree after id selection
      #   @return [Array<Onyx::Graphics::Element>] immutable included-child snapshot
      #   @raise [Onyx::ArgumentError] when the file is absent or XML content is malformed, rootless, or lacks the id
      #   @raise [SystemCallError] when the file cannot be read
      #   @raise [Onyx::MissingComponentError] when onyx/derender is unavailable
      module Include
        require "onyx/derender"

        def Include(file, id, omit: nil) = Derender.evaluate_file(file, self, id:, omit:)

        def IncludeChildren(file, id, omit: nil) = Derender.evaluate_children_file(file, self, id:, omit:)
      rescue ::LoadError => e
        raise unless e.path == "onyx/derender"

        def IncludeChildren(...) = MissingComponentError.("onyx/derender")

        def Include(...) = MissingComponentError.("onyx/derender")
      end
    end
  end
end
