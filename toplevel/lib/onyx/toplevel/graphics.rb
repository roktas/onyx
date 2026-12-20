# frozen_string_literal: true

require "onyx/graphics"

module Onyx
  module Toplevel
    # @overload Canvas(paper, **overrides)
    #   Builds a canvas from a paper profile with optional field overrides.
    #   @param paper [Onyx::Graphics::Paper, Symbol, String] paper object or registered profile
    #   @param overrides [Hash] canvas field overrides
    #   @return [Onyx::Graphics::Canvas]
    #   @raise [Onyx::ArgumentError] when the paper or an override is invalid
    # @overload Canvas(width:, height:, unit: "mm", name: :custom, margins: [])
    #   Builds a canvas from an explicit size.
    #   @param width [Numeric] canvas width
    #   @param height [Numeric] canvas height
    #   @param unit [Symbol, String] SVG unit
    #   @param name [Symbol, String] paper name
    #   @param margins [Array<Numeric>] margin shorthand values
    #   @return [Onyx::Graphics::Canvas]
    #   @raise [Onyx::ArgumentError] when a required field is omitted or a value is invalid
    # @example Build a paper-backed canvas
    #   canvas = Onyx.Canvas :a4, margins: [12, 10]
    # @see Onyx.Canvas
    # @see Onyx::Graphics.canvas
    def Canvas(...) = Graphics.canvas(...)

    # @overload Document(name)
    #   Looks up an existing document profile by name.
    #   @param name [Symbol, String] profile name
    #   @return [Class] document class
    #   @raise [Onyx::ArgumentError] when the profile is unknown
    # @overload Document(name, preambles: Undefined, attributes: Undefined)
    #   Defines or validates a named document profile.
    #   @param name [Symbol, String] profile name
    #   @param preambles [Array<String>, nil, Onyx::Undefined] document preamble lines
    #   @param attributes [Hash, nil, Onyx::Undefined] default root attributes
    #   @return [Class] document class
    #   @raise [Onyx::ArgumentError] when a profile conflicts or metadata is invalid
    # @overload Document(preambles: Undefined, attributes: Undefined)
    #   Defines an anonymous document profile without registering it globally.
    #   @param preambles [Array<String>, nil, Onyx::Undefined] document preamble lines
    #   @param attributes [Hash, nil, Onyx::Undefined] default root attributes
    #   @return [Class] anonymous document class
    #   @raise [Onyx::ArgumentError] when metadata is invalid
    # @example Define and use a document profile
    #   Onyx.Document :icon, attributes: {viewBox: "0 0 24 24"}
    #   drawing = Onyx.SVG(:icon) { circle cx: 12, cy: 12, r: 10 }
    # @see Onyx.Document
    # @see Onyx::Graphics.document
    def Document(...) = Graphics.document(...)

    # Defines or replaces a document profile.
    # @param name [Symbol, String] profile name
    # @param preambles [Array<String>, nil] document preamble lines
    # @param attributes [Hash, nil] default root attributes
    # @return [Class] document class
    # @raise [Onyx::ArgumentError] when the name or metadata is invalid
    # @see Onyx.Document!
    # @see Onyx::Graphics.document!
    def Document!(name, preambles: [], attributes: {})
      Graphics.document!(name, preambles:, attributes:)
    end

    # Builds an SVG document through the full Onyx top-level DSL.
    # @param document [Symbol, String, Class, Onyx::Graphics::Canvas, Onyx::Graphics::Paper] document profile,
    #   document class, or canvas input that uses the default profile
    # @param canvas [Onyx::Graphics::Canvas, Onyx::Graphics::Paper, Symbol, String, Onyx::Undefined, nil] optional
    #   canvas or paper profile
    # @param attributes [Hash] root SVG attributes
    # @yield the document block evaluated in the SVG document context
    # @yieldreturn [void]
    # @return [Onyx::Graphics::Document::Proto] SVG document object
    # @raise [Onyx::ArgumentError] when the document, paper, or canvas arguments are invalid
    # @see Onyx.SVG
    # @see Onyx::Graphics.SVG
    def SVG(document = :default, canvas = Undefined, **attributes, &block)
      Graphics.SVG(document, canvas, **attributes, &block)
    end

    # @overload Mixin(mod, document = Onyx::Graphics::Document::Base)
    #   Adds a named graphics mixture to a document class.
    #   @param mod [Symbol, String] named mixture to mix into the document
    #   @param document [Class] document class receiving the mixture
    #   @return [nil]
    #   @raise [NameError] when a named mixture cannot be resolved
    #   @see Onyx.Mixin
    #   @see Onyx::Graphics::Mixtures.mixin
    # @overload Mixin(mod, document = Onyx::Graphics::Document::Base, &block)
    #   Adds a named graphics mixture and an anonymous extension to a document class.
    #   @param mod [Symbol, String] named mixture to mix into the document
    #   @param document [Class] document class receiving the mixture
    #   @yield optional anonymous mixture module body
    #   @yieldreturn [void]
    #   @return [Module] anonymous mixture
    #   @raise [NameError] when a named mixture cannot be resolved
    #   @see Onyx.Mixin
    #   @see Onyx::Graphics::Mixtures.mixin
    # @overload Mixin(document = Onyx::Graphics::Document::Base, &block)
    #   Adds an anonymous graphics mixture to a document class.
    #   @param document [Class] document class receiving the mixture
    #   @yield anonymous mixture module body
    #   @yieldreturn [void]
    #   @return [Module] anonymous mixture
    #   @raise [Onyx::ArgumentError] when no named mixture or block is given
    #   @see Onyx.Mixin
    #   @see Onyx::Graphics::Mixtures.mixin
    def Mixin(...) = Graphics::Mixtures.mixin(...)

    # @overload Paper(width, height, name = :custom, unit: "mm")
    #   Defines or validates a named paper profile for DSL use.
    #   @param width [Numeric] paper width
    #   @param height [Numeric] paper height
    #   @param name [Symbol, String] paper profile name
    #   @param unit [String, Symbol] size unit
    #   @return [Symbol, String] the original paper profile name
    #   @raise [Onyx::ArgumentError] when the profile is invalid or an existing profile differs
    #   @see Onyx.Paper
    #   @see Onyx::Graphics.paper
    def Paper(...) = Graphics.paper(...)

    # @overload Paper!(width, height, name = :custom, unit: "mm")
    #   Defines or overwrites a named paper profile for DSL use.
    #   @param width [Numeric] paper width
    #   @param height [Numeric] paper height
    #   @param name [Symbol, String] paper profile name
    #   @param unit [String, Symbol] size unit
    #   @return [Symbol, String] the original paper profile name
    #   @raise [Onyx::ArgumentError] when the profile is invalid or the paper name is reserved
    #   @see Onyx.Paper!
    #   @see Onyx::Graphics.paper!
    def Paper!(...) = Graphics.paper!(...)
  end
end
