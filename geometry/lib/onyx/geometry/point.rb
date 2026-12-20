# frozen_string_literal: true

module Onyx
  module Geometry
    # Implementation owner and registry for public affine transformations on Point and lined elements.
    # @api private
    module Affinity
      # Reflects a point across the selected axes.
      #
      # `x:` controls reflection across the x-axis, which negates y. `y:`
      # controls reflection across the y-axis, which negates x.
      # @param x [Boolean] reflect across the x-axis
      # @param y [Boolean] reflect across the y-axis
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when a flag is not Boolean
      def reflect(x: true, y: true)
        Error.("Reflection x flag must be Boolean") unless x.equal?(true) || x.equal?(false)
        Error.("Reflection y flag must be Boolean") unless y.equal?(true) || y.equal?(false)

        with(x: (y ? -1 : 1) * self.x(), y: (x ? -1 : 1) * self.y())
      end

      # Rotates a point around the origin using screen-space degrees.
      # @param a [Numeric] clockwise angle in degrees
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when angle is not a finite real number
      def rotate(a)
        a = Real[:angle, a]
        cos, sin = F.cos(a), F.sin(a)
        with(x: (x * cos) - (y * sin), y: (x * sin) + (y * cos))
      end

      # Scales a point from the origin.
      # @param sx [Numeric] x scale factor
      # @param sy [Numeric, Onyx::Undefined] y scale factor, defaulting to sx
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when a scale is not a finite real number
      def scale(sx, sy = Undefined)
        sx = Real[:sx, sx]
        sy = Real[:sy, Undefined.default(sy, sx)]
        with(x: sx * x, y: sy * y)
      end

      # Skews a point from the origin.
      # @param ax [Numeric] x-axis skew angle in degrees
      # @param ay [Numeric, Onyx::Undefined] y-axis skew angle in degrees, defaulting to ax
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when an angle is not a finite real number
      def skew(ax, ay = Undefined)
        ax = Real[:ax, ax]
        ay = Real[:ay, Undefined.default(ay, ax)]
        with(x: x + (y * F.tan(ax)), y: y + (x * F.tan(ay)))
      end

      # Skews a point along x.
      # @param a [Numeric] skew angle in degrees
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when angle is not a finite real number
      def skew_x(a) = with(x: x + (y * F.tan(Real[:angle, a])))

      # Skews a point along y.
      # @param a [Numeric] skew angle in degrees
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when angle is not a finite real number
      def skew_y(a) = with(y: y + (x * F.tan(Real[:angle, a])))

      # Translates a point.
      # @param dx [Numeric] x offset
      # @param dy [Numeric, Onyx::Undefined] y offset, defaulting to dx
      # @return [Onyx::Geometry::Point]
      # @raise [Onyx::Geometry::Error] when an offset is not a finite real number
      def translate(dx, dy = Undefined)
        dx = Real[:dx, dx]
        dy = Real[:dy, Undefined.default(dy, dx)]
        with(x: x + dx, y: y + dy)
      end
    end

    # Immutable point in SVG/screen coordinates.
    #
    # Use `Point[x, y]` to create a point from two coordinates. Public geometry
    # methods that expect a point also accept `[x, y]`. Explicit Point values are
    # most useful when a result will be transformed, compared, or reused.
    # @example Measure and rotate a point in screen coordinates
    #   point = Onyx::Geometry::Point[3, 4]
    #   Onyx::Geometry::Point.length(Onyx::Geometry::Origin, point) # => 5.0
    #   point.rotate(90).approx.deconstruct # => [-4.0, 3.0]
    # @example Compare positions in screen coordinates
    #   upper = Onyx::Geometry::Point[4, 2]
    #   lower = Onyx::Geometry::Point[4, 8]
    #   upper.above?(lower) # => true
    #   upper.left?([6, 2]) # => true
    # @see Onyx::Geometry::Segment
    # @!parse
    #   class Point
    #     # Creates a point from two coordinates.
    #     # @param x [Numeric] x coordinate
    #     # @param y [Numeric] y coordinate
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when a coordinate is not a finite Numeric
    #     # @example Create a point with mathematical notation
    #     #   Onyx::Geometry::Point[3, 5]
    #     def self.[](x, y); end
    #
    #     # Returns a point reflected across the selected axes.
    #     # @param x [Boolean] reflect across the x-axis
    #     # @param y [Boolean] reflect across the y-axis
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when a flag is not Boolean
    #     def reflect(x: true, y: true); end
    #
    #     # Returns a point rotated around the origin.
    #     # @param a [Numeric] clockwise angle in degrees
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when angle is not a finite real number
    #     def rotate(a); end
    #
    #     # Returns a point scaled from the origin.
    #     # @param sx [Numeric] x scale factor
    #     # @param sy [Numeric, Onyx::Undefined] y scale factor, defaulting to sx
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when a scale is not a finite real number
    #     def scale(sx, sy = Undefined); end
    #
    #     # Returns a point skewed from the origin.
    #     # @param ax [Numeric] x-axis skew angle in degrees
    #     # @param ay [Numeric, Onyx::Undefined] y-axis skew angle in degrees, defaulting to ax
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when an angle is not a finite real number
    #     def skew(ax, ay = Undefined); end
    #
    #     # Returns a point skewed along x.
    #     # @param a [Numeric] skew angle in degrees
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when angle is not a finite real number
    #     def skew_x(a); end
    #
    #     # Returns a point skewed along y.
    #     # @param a [Numeric] skew angle in degrees
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when angle is not a finite real number
    #     def skew_y(a); end
    #
    #     # Returns a translated point.
    #     # @param dx [Numeric] x offset
    #     # @param dy [Numeric, Onyx::Undefined] y offset, defaulting to dx
    #     # @return [Onyx::Geometry::Point]
    #     # @raise [Onyx::Geometry::Error] when an offset is not a finite real number
    #     def translate(dx, dy = Undefined); end
    #   end
    Point = Data.define(:x, :y) do
      include Comparable
      include Affinity

      # @!attribute [r] x
      #   @return [Float] x coordinate
      # @!attribute [r] y
      #   @return [Float] y coordinate

      # Returns the screen-space angle from one point to another.
      # @param starting [Onyx::Geometry::Point, Array<Numeric>] start point
      # @param ending [Onyx::Geometry::Point, Array<Numeric>] end point
      # @return [Float] clockwise angle in degrees
      # @raise [Onyx::Geometry::Error] when either point cannot be coerced
      def self.angle(starting, ending)
        starting, ending = Tuples[Point, starting, ending]
        F.atan2(ending.y - starting.y, ending.x - starting.x)
      end

      # Compares two points with optional numeric precision.
      # @param this [Onyx::Geometry::Point, Array<Numeric>] first point
      # @param that [Onyx::Geometry::Point, Array<Numeric>] second point
      # @param precision [Integer, nil] decimal precision, or nil for the current function default
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when either point cannot be coerced
      def self.eq?(this, that, precision: nil)
        this, that = Tuples[self, this, that]
        F.eq?(this.x, that.x, precision:) && F.eq?(this.y, that.y, precision:)
      end

      # Returns the Euclidean distance between two points.
      # @param starting [Onyx::Geometry::Point, Array<Numeric>] start point
      # @param ending [Onyx::Geometry::Point, Array<Numeric>] end point
      # @return [Float]
      # @raise [Onyx::Geometry::Error] when either point cannot be coerced
      def self.length(starting, ending)
        starting, ending = Tuples[Point, starting, ending]
        ::Math.hypot(starting.x - ending.x, starting.y - ending.y)
      end

      # Returns the midpoint between two points.
      # @param starting [Onyx::Geometry::Point, Array<Numeric>] first point
      # @param ending [Onyx::Geometry::Point, Array<Numeric>] second point
      # @return [Onyx::Geometry::Point] midpoint
      # @raise [Onyx::Geometry::Error] when either point cannot be coerced
      def self.midpoint(starting, ending)
        starting, ending = Tuples[Point, starting, ending]
        self[(starting.x / 2.0) + (ending.x / 2.0), (starting.y / 2.0) + (ending.y / 2.0)]
      end

      # Returns the origin point.
      # @return [Onyx::Geometry::Point]
      def self.origin
        new(x: 0.0, y: 0.0)
      end

      # Creates a point.
      # @param x [Numeric] x coordinate
      # @param y [Numeric] y coordinate
      # @return [void]
      # @raise [Onyx::Geometry::Error] when a coordinate is not a finite Numeric
      def initialize(x:, y:) = super(x: Real[:x, x], y: Real[:y, y])

      # Compares points by x, then y.
      # @param other [Object] point or two-item coordinate array to compare
      # @return [Integer, nil] comparison result, or nil when other is not a valid point value
      def <=>(other)
        deconstruct <=> Tuple[Point, other].deconstruct
      rescue Error
        nil
      end

      # Reports whether this point is at or above another point in screen coordinates.
      # @param other [Onyx::Geometry::Point, Array<Numeric>] point to compare
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when other cannot be coerced
      def above?(other) = y <= Tuple[Point, other].y

      # Returns a point rounded to precision.
      # @param precision [Integer, nil] decimal precision, or nil for the current function default
      # @return [Onyx::Geometry::Point]
      def approx(precision = nil) = with(x: F.approx(x, precision), y: F.approx(y, precision))

      # Reports whether this point is at or below another point in screen coordinates.
      # @param other [Onyx::Geometry::Point, Array<Numeric>] point to compare
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when other cannot be coerced
      def below?(other) = y >= Tuple[Point, other].y

      # Compares this point with optional numeric precision.
      # @param other [Onyx::Geometry::Point, Array<Numeric>] point to compare
      # @param precision [Integer, nil] decimal precision, or nil for the current function default
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when other cannot be coerced
      def eq?(other, precision: nil) = self.class.eq?(self, other, precision:)

      # Reports whether this point is at or left of another point.
      # @param other [Onyx::Geometry::Point, Array<Numeric>] point to compare
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when other cannot be coerced
      def left?(other) = x <= Tuple[Point, other].x

      # Reports whether this point is at or right of another point.
      # @param other [Onyx::Geometry::Point, Array<Numeric>] point to compare
      # @return [Boolean]
      # @raise [Onyx::Geometry::Error] when other cannot be coerced
      def right?(other) = x >= Tuple[Point, other].x

      # Formats point coordinates for SVG coordinate-list attributes.
      # @return [String]
      def to_cs = "#{F.approx(x)},#{F.approx(y)}"

      # Formats the point for display.
      # @return [String]
      def to_s = "(#{to_cs})"

      # Reports exact coordinate equality, overriding Comparable#==.
      # @param other [Object] object to compare
      # @return [Boolean]
      def ==(other) = eql?(other)
    end

    private_constant :Affinity

    # Origin point in SVG/screen coordinates.
    Origin = Point.origin
  end
end
