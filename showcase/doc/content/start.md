+++
title = "Introduction"
weight = 1
[extra]
group = "Start"
+++

Onyx creates SVG drawings with Ruby.

## Install and run

On macOS and Linux, install Onyx with Homebrew.

```bash
brew install roktas/tap/onyx
```

Save this script as `badge.orb`:

```ruby
#!/usr/bin/env -S ruby -S onyx

SVG width: 120, height: 60 do
  rect x: 4, y: 4, width: 112, height: 52, rx: 8, fill: "gold"
  circle cx: 60, cy: 30, r: 16, fill: "tomato"
end.Save "badge.svg"
```

Run the script:

```bash
onyx badge.orb
```

Open `badge.svg` in a browser. The gold panel contains a centered red circle.
Omitting the profile uses `:default`, which supplies the SVG namespace for a standalone file.

To use Onyx in a Ruby application, see [Library usage](@/usage.md#libraries).

## See a complete drawing

The meter has ten LEDs. The Ruby script dims the last three.

{{<example name="meter" />}}

## Run an example

If you cloned the repository and Onyx is installed on your system, run the example from the checkout:

```bash
onyx showcase/srv/meter.orb
```

To use the gem versions locked by the checkout, run the command through Bundler:

```bash
bundle exec onyx showcase/srv/meter.orb
```

The script writes `showcase/srv/meter.svg` because it ends with `Save`. To write SVG to standard output instead,
use `Out` in the script.

## Installation details

The Homebrew formula installs Ruby, the `onyx` and `imus` commands, and the PDF and PNG export dependencies.
It includes Toji for editable PDF and `pdfcpu` for headless PDF operations. Inkscape remains an optional external backend.

For a Ruby application, use Ruby 4.0 or newer and add the umbrella gem to the application's Gemfile.

> **Gem name.** Use `onyx-toplevel` in the Gemfile and `require "onyx/toplevel"` in Ruby. The `onyx` gem on RubyGems is a separate project.

```ruby
gem "onyx-toplevel", git: "https://github.com/roktas/onyx.git",
  tag: "v1.0.0", require: "onyx/toplevel"
```

`onyx-toplevel` installs the script runner, the `SVG` facade, the Appendix development tools, and all runtime components.

### Install Toji for editable PDF

If you installed Onyx with Bundler and need [PDF export with `Imprint`](@/output.md#editable-pdf), install Toji separately.

```bash
brew install roktas/tap/toji
```

### Choose a gem

Libraries that need fewer dependencies can install focused component gems:

| Scenario                                                | Install                         | Require                                          |
| ------------------------------------------------------- | ------------------------------- | ------------------------------------------------ |
| Build and render SVG only                               | `onyx-graphics`                | `require "onyx/graphics"`                       |
| Build and validate SVG without the full toolkit         | `onyx-graphics`, `onyx-standard` | `require "onyx/graphics"`                       |
| Use geometry values and transformations without the DSL | `onyx-geometry`                | `require "onyx/geometry"`                       |
| Convert SVG or XML back into Onyx source               | `onyx-derender`                | `require "onyx/derender"`                       |
| Use grids, rulers, tiles, or export integrations        | `onyx-sundries`                | `require "onyx/sundries"`                       |
| Package the agent skill or lint `.orb` source         | `onyx-appendix`                | `require "onyx/appendix"` or the RuboCop plugin |

For example, a service that only builds SVG can install `onyx-graphics` and use
`Onyx::Graphics.SVG(...)`. The full `SVG` facade and the `onyx` executable belong to the umbrella gem. Add
`onyx-standard` to validate element and attribute names. Bundler installs shared support gems such as
`onyx-function` as transitive dependencies.

SVG-only library use needs no native graphics packages. The Homebrew package already installs the PDF and PNG
dependencies. Applications that install gems directly must provide the optional `cairo`, `rsvg2`, and `hexapdf` gems
and their system libraries. See the
[`onyx-sundries` package guide](https://github.com/roktas/onyx/tree/main/sundries) for those prerequisites.

The full installation also packages Onyx's agent skill. Run `onyx --skill` to locate it, then follow the
[Appendix setup guide](https://github.com/roktas/onyx/tree/main/appendix).

Continue with [Documents](@/documents.md) to choose a canvas and document profile, or browse the tested
[Examples](@/examples.md) for complete drawings.
