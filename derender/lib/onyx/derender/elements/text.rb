# frozen_string_literal: true

module Onyx
  module Derender
    module Elements
      # Element strategy for text nodes.
      # @api private
      module Text
        # Converts a text node into unformatted Onyx DSL lines.
        # @return [Array<String>] unformatted Ruby source lines
        def decompile(*) = ["_ #{Ruby.literal(content)}"]
      end

      # Element strategy for CDATA sections.
      # @api private
      module CData
        # Converts CDATA into a floating content node.
        # @return [Array<String>] unformatted Ruby source lines
        def decompile(*)
          ["_ Onyx::Graphics::Content.verbatim(#{Ruby.literal(XML.cdata(content))})"]
        end
      end
    end
  end
end
