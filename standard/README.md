# Onyx Standard

Onyx Standard supplies the SVG element and attribute data used by validation.

## Install

```ruby
gem "onyx-standard", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/standard"
```

## Require

```ruby
require "onyx/standard"
```

## Example

```ruby
Onyx::Standard.element?(:rect)
Onyx::Standard.attribute?(:width)
Onyx::Standard.conform(:rect, attributes: %i[width height]) # => true
```

The component validates names, attributes, content, and nesting against Onyx's bundled SVG compatibility data.
`conform` raises `Onyx::ValidationError` when a known usage violates that data.

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

This gem needs only Ruby and its Ruby dependencies.

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/standard>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
