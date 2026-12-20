[![test status](https://github.com/roktas/onyx/actions/workflows/test.yml/badge.svg)](https://github.com/roktas/onyx/actions/workflows/test.yml)

# Onyx

Onyx is a Ruby toolkit for creating SVG through a compact DSL. It uses SVG element names directly. Drawings stay
close to their output while retaining Ruby's composition and reuse.

The full guides, DSL catalog, API reference, and rendered examples are at [onyx.alef.tr](https://onyx.alef.tr).

## Install

On macOS and Linux, install the command-line toolkit with Homebrew.

```sh
brew install roktas/tap/onyx
```

The formula installs Ruby, the `onyx` and `imus` commands, and the PDF and PNG export dependencies. It includes Toji
for editable PDF and `pdfcpu` for headless PDF operations. Run `onyx --skill` to find the packaged agent skill.

For a Ruby application, add the `onyx-toplevel` gem to the application's Gemfile. Its Ruby require path is `onyx/toplevel`.

```ruby
gem "onyx-toplevel", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/toplevel"
```

For editable PDF exports with Bundler, [install Toji separately](https://onyx.alef.tr/start/#install-toji-for-editable-pdf).

See [Onyx Appendix](appendix/README.md) for agent-skill and RuboCop setup, including the difference between Homebrew
and versioned gem paths.

## Quick start

Build a 120-by-60 SVG document and save it as `badge.svg`:

```ruby
require "onyx/toplevel"

drawing = SVG width: 120, height: 60 do
  rect x: 4, y: 4, width: 112, height: 52, rx: 8, fill: "gold"
  circle cx: 60, cy: 30, r: 16, fill: "tomato"
end

drawing.Save "badge.svg"
```

Open `badge.svg` in a browser. The `:default` profile supplies the SVG namespace and XML declaration.
For a data-driven drawing, see [Meter](https://onyx.alef.tr/start/#see-a-complete-drawing).
Its [runnable source](showcase/srv/meter.orb) builds a row of LEDs and dims the last three through a callback.

Library operations use capitalized facade methods such as `SVG.Canvas`. Related Ruby types and namespaces use
double-colon names such as `SVG::Canvas`. Executable `.orb` scripts promote those operations as bare DSL words.

Onyx also runs executable `.orb` drawing scripts. See [Introduction](https://onyx.alef.tr/start/)
for installation details and [Examples](https://onyx.alef.tr/examples/) for complete drawings with rendered output.
The `onyx` and `imus` commands accept a file, `-`, or standard input when no file is given.

## Choose a package

`onyx-toplevel` is the umbrella gem. It installs the script runner, the `SVG` facade, the Appendix development extras, and all
runtime component gems. This is the simplest Bundler dependency for applications and drawing scripts:

```ruby
gem "onyx-toplevel", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/toplevel"
```

The source tree also builds separate gems for libraries that need a smaller dependency surface:

| Scenario                                                | Install                         | Entry point                                      |
| ------------------------------------------------------- | ------------------------------- | ------------------------------------------------ |
| Build and render SVG only                               | `onyx-graphics`                | `require "onyx/graphics"`                       |
| Build and validate SVG without the full toolkit         | `onyx-graphics`, `onyx-standard` | `require "onyx/graphics"`                       |
| Use geometry values and transformations without the DSL | `onyx-geometry`                | `require "onyx/geometry"`                       |
| Convert SVG or XML back into Onyx source               | `onyx-derender`                | `require "onyx/derender"`                       |
| Use grids, rulers, tiles, or export integrations        | `onyx-sundries`                | `require "onyx/sundries"`                       |
| Package the agent skill or lint `.orb` source         | `onyx-appendix`                | `require "onyx/appendix"` or the RuboCop plugin |

For example, a service that only builds SVG can install `onyx-graphics`. Its focused API is
`Onyx::Graphics.SVG(...)`. The full `SVG` facade and the `onyx` executable belong to the umbrella gem. Add
`onyx-standard` to validate element and attribute names. Components install shared support gems such as
`onyx-function` transitively. Native PDF and PNG export gems remain optional with `onyx-sundries`. The umbrella gem
adds `onyx --skill` to locate the matching Appendix skill.

## Requirements

Onyx requires Ruby 4.0 or newer. SVG output has no native graphics dependencies. Gem-based PDF and PNG export uses
optional Cairo, librsvg, and HexaPDF integrations documented in [Onyx Sundries](sundries/README.md#native-prerequisites).

## Links

- [Documentation](https://onyx.alef.tr)
- [API reference](https://onyx.alef.tr/api/ruby/)
- [Changelog](CHANGELOG.md)
- [Issue tracker](https://github.com/roktas/onyx/issues)

## Acknowledgments

Onyx was inspired by [Victor](https://github.com/DannyBen/victor). Victor is a smaller alternative for projects that
need a narrower API. Some Showcase examples were adapted from Victor's examples with thanks to its author.

## License

Onyx is available under the [GNU General Public License, version 3 or later](LICENSE).
