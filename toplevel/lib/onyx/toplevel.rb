# frozen_string_literal: true

require "onyx/derender"
require "onyx/function"
require "onyx/geometry"
require "onyx/graphics"
require "onyx/standard"
require "onyx/sundries"

require_relative "toplevel/version"

require_relative "toplevel/dsl"
require_relative "svg"

# SVG-domain facade installed by `require "onyx/toplevel"`.
# @return [Module] the public SVG operations and types
SVG = Onyx::SVG

# @overload SVG(document = :default, canvas = Undefined, **attributes, &block)
#   Builds an SVG document through the default top-level DSL entrypoint.
#   @param document [Symbol, String, Class, Onyx::Graphics::Canvas, Onyx::Graphics::Paper] document profile,
#     document class, or canvas input that uses the default profile
#   @param canvas [Onyx::Graphics::Canvas, Onyx::Graphics::Paper, Symbol, String, Onyx::Undefined, nil] optional
#     canvas or paper profile
#   @param attributes [Hash] root SVG attributes
#   @yield the document block evaluated in the SVG document context
#   @yieldreturn [void]
#   @return [Onyx::Graphics::Document::Proto] an SVG document object, ready for separate rendering
#   @raise [Onyx::ArgumentError] when the document, paper, or canvas arguments are invalid
# @example Build through the global library entrypoint
#   SVG(:minimal) { circle r: 4 }.Render
# @see Onyx.SVG
# @see Onyx::Toplevel#SVG
def SVG(...) = Onyx.SVG(...)

# Full top-level API for Onyx library and script consumers.
#
# `require "onyx/toplevel"` installs the global document builder `SVG(...)` and the independent {Onyx::SVG} facade. SVG-domain
# operations use capitalized method names on that facade, such as `SVG.Canvas`, `SVG.Paper`, and `SVG.Derender`. Types
# and namespaces use Ruby's double-colon notation, such as `SVG::Canvas`. Promoted toolkit operations are also
# available on `Onyx` for consumers that prefer the full namespace. {SVG.Module} is a facade-only convenience
# constructor. Process-level operations such as {Onyx.execute} remain on `Onyx`, not the SVG facade.
#
# Including this module in a class or module installs the DSL methods plus convenience constants `F`, `Geometry`,
# `Origin`, and `Export`. Script execution provides the same promoted scope. Extending a module does the same. Extending
# an ordinary object installs methods only and does not write promoted constants to `Object`. Focused component requires
# expose their namespaced component APIs instead of this full top-level surface.
#
# `Load` is meaningful only during {Onyx.execute}, {Onyx.execute_file}, or command-line script execution. It resolves
# nested `.orb` files through the active executor scope. It is not a general-purpose replacement for Ruby `require`.
#
# @example Include the DSL in an object
#   class Drawing
#     include Onyx
#   end
# @see https://onyx.alef.tr/usage/ Usage guide
# @see https://onyx.alef.tr/compose/ Composition guide
module Onyx
  # @!method self.Canvas(...)
  #   Builds a canvas from a paper profile or explicit dimensions.
  #   @return [Onyx::Graphics::Canvas] canvas value
  #   @see Onyx::Toplevel#Canvas
  # @!method self.Document(...)
  #   Defines, validates, or looks up a document profile.
  #   @return [Class] document class
  #   @see Onyx::Toplevel#Document
  # @!method self.Document!(...)
  #   Defines or replaces a document profile.
  #   @return [Class] document class
  #   @see Onyx::Toplevel#Document!
  # @!method self.SVG(...)
  #   Builds an SVG document through the explicit namespaced top-level API.
  #   @return [Onyx::Graphics::Document::Proto] SVG document object
  #   @see Onyx::Toplevel#SVG
  # @!method self.Mixin(...)
  #   Extends a document profile with a named or anonymous graphics mixture.
  #   @return [Module, nil] anonymous mixture when supplied, otherwise nil
  #   @see Onyx::Toplevel#Mixin
  # @!method self.Paper(...)
  #   Defines or validates a named paper profile.
  #   @return [Symbol, String] original paper profile name
  #   @see Onyx::Toplevel#Paper
  # @!method self.Paper!(...)
  #   Defines or overwrites a named paper profile.
  #   @return [Symbol, String] original paper profile name
  #   @see Onyx::Toplevel#Paper!
  # @!method self.Grid(...)
  #   Fits a drawable grid to a graphics canvas.
  #   @return [Onyx::Sundries::Grid] fitted grid
  #   @see Onyx::Toplevel#Grid
  # @!method self.Ruler(...)
  #   Fits major and minor intervals into a span.
  #   @return [Onyx::Sundries::Ruler] fitted ruler
  #   @see Onyx::Toplevel#Ruler
  # @!method self.Decompile(...)
  #   Converts inline SVG/XML into an immutable Derender node.
  #   @return [Onyx::Derender::Node] selected node
  #   @see Onyx::Toplevel#Decompile
  # @!method self.DecompileFile(...)
  #   Converts an SVG/XML file into an immutable Derender node.
  #   @return [Onyx::Derender::Node] selected node
  #   @see Onyx::Toplevel#DecompileFile
  # @!method self.Derender(...)
  #   Converts inline SVG/XML into formatted Onyx DSL source.
  #   @return [String] formatted Onyx DSL source
  #   @see Onyx::Toplevel#Derender
  # @!method self.DerenderFile(...)
  #   Converts an SVG/XML file into formatted Onyx DSL source.
  #   @return [String] formatted Onyx DSL source
  #   @see Onyx::Toplevel#DerenderFile
  # @!method self.Evaluate(...)
  #   Includes an inline SVG/XML node under a graphics element.
  #   @return [Onyx::Graphics::Element] included element
  #   @see Onyx::Toplevel#Evaluate
  # @!method self.EvaluateFile(...)
  #   Includes an SVG/XML file node under a graphics element.
  #   @return [Onyx::Graphics::Element] included element
  #   @see Onyx::Toplevel#EvaluateFile
  # @!method self.EvaluateChildren(...)
  #   Includes only an inline SVG/XML node's children under a graphics element.
  #   @return [Array<Onyx::Graphics::Element>] immutable included-child snapshot
  #   @see Onyx::Toplevel#EvaluateChildren
  # @!method self.EvaluateChildrenFile(...)
  #   Includes only an SVG/XML file node's children under a graphics element.
  #   @return [Array<Onyx::Graphics::Element>] immutable included-child snapshot
  #   @see Onyx::Toplevel#EvaluateChildrenFile
  # @!method self.Load(...)
  #   Loads nested `.orb` files through the active executor scope.
  #   @return [Array<String>] requested file names
  #   @see Onyx::Toplevel#Load

  # Installs the full toplevel DSL into an including class or module.
  # @param base [Module] the class or module receiving the DSL methods
  # @return [void]
  # @api private
  def self.included(base)
    super
    base.include(Toplevel)
  end

  # Installs the full toplevel DSL into an extending object or module.
  # @param base [Object] the receiver extended with the DSL methods
  # @return [void]
  # @note Promoted constants are written only when base is a module or class.
  # @api private
  def self.extended(base)
    super
    base.extend(Toplevel)
  end

  private_class_method :extended, :included
end
