# frozen_string_literal: true

module Onyx
  module Geometry
    # Generated superclass for Polygon.
    # @api private
    PolygonBase = Element.lined
    private_constant :PolygonBase

    # Variable-size closed lined element with at least three vertices.
    # @!method self.[](*segments, position: Origin)
    #   Builds a polygon from boundary segments.
    #   @param segments [Array<Onyx::Geometry::Segment, Array<Numeric>>] boundary segments
    #   @param position [Onyx::Geometry::Point, Array<Numeric>] starting point
    #   @return [Onyx::Geometry::Polygon]
    #   @raise [Onyx::Geometry::Error] when inputs cannot be coerced or do not form a polygon
    # @!method self.call(*points)
    #   Builds a polygon from boundary points.
    #   @param points [Array<Onyx::Geometry::Point, Array<Numeric>>] boundary points without a repeated closing point
    #   @return [Onyx::Geometry::Polygon]
    #   @raise [Onyx::Geometry::Error] when inputs cannot be coerced or do not form a polygon
    # @!method self.from_segments(*segments, position: Origin)
    #   Builds a polygon from boundary segments.
    #   @param segments [Array<Onyx::Geometry::Segment, Array<Numeric>>] boundary segments
    #   @param position [Onyx::Geometry::Point, Array<Numeric>] starting point
    #   @return [Onyx::Geometry::Polygon]
    #   @raise [Onyx::Geometry::Error] when inputs cannot be coerced or do not form a polygon
    # @!method self.from_points(*points)
    #   Builds a polygon from boundary points.
    #   @param points [Array<Onyx::Geometry::Point, Array<Numeric>>] boundary points without a repeated closing point
    #   @return [Onyx::Geometry::Polygon]
    #   @raise [Onyx::Geometry::Error] when inputs cannot be coerced or do not form a polygon
    # @!method perimeter
    #   Returns the closed path perimeter.
    #   @return [Float]
    # @example Pair point notation with its English convenience
    #   points = [[0, 0], [2, 0], [1, 1]]
    #   segments = Onyx::Geometry::Polygon.(*points).segments
    #   Onyx::Geometry::Polygon[*segments] == Onyx::Geometry::Polygon.from_segments(*segments)
    #   Onyx::Geometry::Polygon.(*points) == Onyx::Geometry::Polygon.from_points(*points)
    # @example Classify points against a closed boundary
    #   polygon = Onyx::Geometry::Polygon.([0, 0], [6, 0], [3, 4])
    #   polygon.inside?([3, 2]) # => true
    #   polygon.on?([3, 0])     # => true
    #   polygon.outside?([7, 2]) # => true
    class Polygon < PolygonBase
      private

      def validate_geometry!
        Error.("Polygon requires at least three vertices") if points.size < 4
      end
    end
  end
end
