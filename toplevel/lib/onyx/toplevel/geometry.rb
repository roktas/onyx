# frozen_string_literal: true

require "onyx/geometry"

module Onyx
  module Toplevel
    promote Geometry
    promote Geometry::Origin, :Origin
  end
end
