# frozen_string_literal: true

require "onyx/function"

require_relative "graphics/auxiliary"
require_relative "graphics/attribute"
require_relative "graphics/element"
require_relative "graphics/mixtures"

require_relative "graphics/document"

require_relative "graphics/version"

module Onyx
  # SVG document builder and DSL namespace.
  #
  # A document profile controls root metadata and preambles. A {Canvas} controls
  # physical size, margins, viewport, and viewBox. {Graphics.SVG} combines them
  # into an element tree. Library code keeps that tree as an object until it
  # explicitly renders, validates, saves, or exports it.
  #
  # @example Build and render a minimal SVG document
  #   drawing = Onyx::Graphics.SVG :minimal, width: 10, height: 10 do
  #     circle cx: 5, cy: 5, r: 4
  #   end
  #   drawing.Render #=> "<svg width=\"10\" height=\"10\">\n  <circle cx=\"5\" cy=\"5\" r=\"4\"/>\n</svg>"
  # @see https://onyx.alef.tr/documents/ SVG construction and profile guide
  # @see https://onyx.alef.tr/compose/ Composition guide
  # @see https://onyx.alef.tr/examples/ Runnable drawing examples
  # @see Onyx::Graphics::Document
  # @see Onyx::Graphics::Canvas
  module Graphics
    # @overload canvas(paper, **overrides)
    #   Builds a canvas from a paper profile with optional field overrides.
    #   @param paper [Onyx::Graphics::Paper, Symbol, String] paper object or registered profile
    #   @param overrides [Hash] canvas field overrides
    #   @return [Onyx::Graphics::Canvas]
    #   @raise [Onyx::ArgumentError] when the paper or an override is invalid
    # @overload canvas(width:, height:, unit: "mm", name: :custom, margins: [])
    #   Builds a canvas from an explicit size.
    #   @param width [Numeric] canvas width
    #   @param height [Numeric] canvas height
    #   @param unit [Symbol, String] SVG unit
    #   @param name [Symbol, String] paper name
    #   @param margins [Array<Numeric>] margin shorthand values
    #   @return [Onyx::Graphics::Canvas]
    #   @raise [Onyx::ArgumentError] when a required field is omitted or a value is invalid
    # @example Use the component constructor in library code
    #   page = Onyx::Graphics.canvas(:a4, margins: [12, 10])
    #   icon = Onyx::Graphics.canvas(width: 24, height: 24, unit: :px)
    #   [page.name, icon.viewport] # => [:a4, {width: "24.0px", height: "24.0px"}]
    def canvas(...)
      Graphics::Canvas.call(...)
    end

    # @overload document(name)
    #   Looks up an existing document profile by name.
    #   @param name [Symbol, String] profile name
    #   @return [Class] document class
    #   @raise [Onyx::ArgumentError] when the profile is unknown
    # @overload document(name, preambles: Undefined, attributes: Undefined)
    #   Looks up a named profile when both definition keywords are omitted. Supplying `preambles:` or `attributes:`
    #   defines a named profile, or returns an existing profile when every explicitly supplied field matches. Omitted
    #   fields are ignored during existing-profile comparison. Profile containers and strings are copied into the
    #   process-global, thread-atomic registry. Attribute names and nested Hash keys are normalized. Nil attributes are
    #   omitted. Update suffixes remain available for document-class inheritance. Mutable non-container values are
    #   stringified once before registration. Concurrent identical definitions return the same registered class.
    #   @param name [Symbol, String] profile name
    #   @param preambles [Array<String>, nil, Onyx::Undefined] document preamble lines
    #   @param attributes [Hash, nil, Onyx::Undefined] default root attributes. Nil means an empty Hash
    #   @return [Class] document class
    #   @raise [Onyx::ArgumentError] when a profile conflicts or metadata is invalid XML, cyclic, or cannot be stringified
    # @overload document(preambles: Undefined, attributes: Undefined)
    #   Defines an anonymous document profile without registering it globally.
    #   @param preambles [Array<String>, nil, Onyx::Undefined] document preamble lines
    #   @param attributes [Hash, nil, Onyx::Undefined] default root attributes. Nil means an empty Hash
    #   @return [Class] anonymous document class
    #   @raise [Onyx::ArgumentError] when metadata is invalid XML, cyclic, or cannot be stringified
    # @example Define, look up, and inspect a named document
    #   Onyx::Graphics.document(:card, attributes: {viewBox: "0 0 100 60"})
    #   Onyx::Graphics::Document.fetch(:card)              # => the registered document class
    #   Onyx::Graphics::Document.profile(:card).attributes # => {viewBox: "0 0 100 60"}
    # @example Define an anonymous document without changing the registry
    #   klass = Onyx::Graphics.document(attributes: {viewBox: "0 0 10 10"})
    #   klass.profile.name # => nil
    # @example Define and use a named profile from library code
    #   Onyx::Graphics.document(:badge, attributes: {viewBox: "0 0 24 24"})
    #   drawing = Onyx::Graphics.SVG(:badge) { circle cx: 12, cy: 12, r: 10 }
    #   drawing[:viewBox] # => "0 0 24 24"
    def document(name = Undefined, preambles: Undefined, attributes: Undefined)
      Graphics::Document.define(name, preambles:, attributes:)
    end

    # Defines or replaces a document profile class.
    # Validation and snapshot capture complete before an existing registration is atomically replaced.
    # Use the non-bang {#document} for ordinary idempotent definitions. This
    # bang form is an explicit process-global replacement.
    # @param name [Symbol, String] profile name
    # @param preambles [Array<String>, nil] document preamble lines
    # @param attributes [Hash, nil] default root attributes. Nil means an empty Hash
    # @return [Class] document class
    # @raise [Onyx::ArgumentError] when the name or metadata is invalid XML, cyclic, or cannot be stringified
    def document!(name, preambles: [], attributes: {})
      Graphics::Document.define(name, preambles:, attributes:, overwrite: true)
    end

    # Defines a paper profile unless the same profile already exists.
    # Registration is process-global and thread-atomic. Identical concurrent definitions are idempotent. Conflicting
    # definitions are rejected.
    # @param width [Numeric] paper width
    # @param height [Numeric] paper height
    # @param name [Symbol, String] profile name
    # @param unit [Symbol, String] SVG unit
    # @return [Symbol, String] original profile name
    # @raise [Onyx::ArgumentError] when the profile is invalid or an existing profile has different dimensions
    def paper(width, height, name = :custom, unit: "mm")
      Graphics::Paper.define(name, width:, height:, unit:, overwrite: false)

      name
    end

    # Defines or replaces a paper profile.
    # Use this only when replacing the process-global meaning of a name is intentional.
    # @param width [Numeric] paper width
    # @param height [Numeric] paper height
    # @param name [Symbol, String] profile name
    # @param unit [Symbol, String] SVG unit
    # @return [Symbol, String] original profile name
    # @raise [Onyx::ArgumentError] when the profile is invalid or the profile name is reserved
    def paper!(width, height, name = :custom, unit: "mm")
      name.tap { Graphics::Paper.define(name, width:, height:, unit:, overwrite: true) }
    end

    # Builds an SVG root element tree without rendering it.
    #
    # The first argument selects root metadata, or supplies the canvas while using the default profile. The second
    # supplies canvas attributes when the first argument is a profile. Keyword attributes are applied after both.
    # @param document [Symbol, String, Class, Onyx::Graphics::Canvas, Onyx::Graphics::Paper] document profile,
    #   document class, or canvas input that uses the default profile
    # @param canvas [Onyx::Graphics::Canvas, Onyx::Graphics::Paper, Symbol, String, Onyx::Undefined, nil] canvas input
    # @yield evaluates the drawing DSL in the root element
    # @yieldreturn [Object] ignored block result
    # @return [Onyx::Graphics::Document::Proto] SVG root element
    # @raise [Onyx::ArgumentError] when the document/canvas profile or root XML attributes are invalid
    def SVG(document = :default, canvas = Undefined, **, &block)
      if canvas.equal?(Undefined) && (document.is_a?(Canvas) || document.is_a?(Paper))
        document, canvas = :default, document
      end

      Graphics::Document.(document, canvas, **, &block)
    end

    extend self
  end
end
