# Onyx Derender

Onyx Derender converts SVG or XML back into Onyx DSL source.

## Install

```ruby
gem "onyx-derender", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/derender"
```

## Require

```ruby
require "onyx/derender"
```

## Example

```ruby
source = "<svg><rect width=\"3\" height=\"5\"/></svg>"
puts Onyx::Derender.derender(source)
# SVG do
#   rect width: 3, height: 5
# end

source = '<svg><rect id="mark" style="fill: red" width="3"/></svg>'
puts Onyx::Derender.derender(source, omit: %i[id style])
# SVG do
#   rect width: 3
# end
```

Use `decompile` to inspect an immutable parsed node. Use `evaluate` to add a selected node directly to an existing
Onyx document. Generated source is ordinary Ruby. Review it and integrate it statically instead of evaluating it
dynamically.

Derender reads the XML encoding declaration or byte-order mark. Generated Ruby and rendered XML use UTF-8.
The XML declaration keeps its version and standalone flag, with any encoding field changed to UTF-8.

## Executable

```sh
imus --omit id --omit style drawing.svg
```

Omit the file or pass `-` to read SVG from standard input:

```sh
imus --omit id < drawing.svg
```

`imus` prints generated Onyx source. With `onyx-toplevel` installed, `--normalize` prints SVG after a round trip through the DSL:

```sh
imus --normalize --omit id --omit style < drawing.svg
```

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

This gem needs no native libraries of its own. Nokogiri can use platform packages on some Ruby platforms.

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/derender>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
