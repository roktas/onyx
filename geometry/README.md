# Onyx Geometry

Onyx Geometry provides the small set of geometric values and operations used by Onyx drawings.

## Install

```ruby
gem "onyx-geometry", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/geometry"
```

## Require

```ruby
require "onyx/geometry"
```

## Example

```ruby
rect = Onyx::Geometry::Rect[3, 5]
rect.center                    # => Point[1.5, 2.5]
rect.closed?                   # => true
rect.vertices.size             # => 4
rect.points.size               # => 5
rect.translate(2, 1).position # => Point[2.0, 1.0]

Onyx::Geometry::Point.midpoint([0, 0], [3, 5]) # => Point[1.5, 2.5]
```

Geometry uses SVG screen coordinates. Positive x goes right, positive y goes down, and positive angles turn clockwise.
Operations return new immutable values.

Open lined paths expose `starting`, `ending`, and `reverse`. Use `closed?` to distinguish open and closed boundaries.
Closed lined paths repeat their first vertex at the end of `points`. `vertices` omits that path-closing repetition.

`Ellipse` and `Circle` describe closed boundaries. `Arc` selects a finite, directed part of an ellipse:

```ruby
ellipse = Onyx::Geometry::Ellipse[40, 20, position: [50, 30]]
arc = ellipse.arc starting_angle: 180, extent: 120
arc.box
arc.length
arc.intersection Onyx::Geometry::Equation.vertical(50)
```

Positive extent turns clockwise. Its absolute value must be less than 360 degrees.
Bounds and length do not depend on display precision. Closed ellipses and circles also support line sweeps.

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

This gem needs only Ruby and its Ruby dependencies.

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/geometry>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
