# Onyx Showcase

Onyx Showcase packages the executable examples, their SVG output, and support code for the documentation site.

## Install

```ruby
gem "onyx-showcase", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: false
```

## Contents

The gem is an asset package rather than a runtime API. It contains executable `.orb` examples and their expected SVG
output. It also contains private build support for the documentation site. The test suite runs each example and
compares its output.

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

Showcase examples use the top-level Onyx stack. SVG-only examples need no native export gems.

PDF/PNG export workflows match `onyx-sundries` and require the optional Ruby gems `cairo`, `rsvg2`, and `hexapdf`.
On Debian/Ubuntu:

```sh
sudo apt-get update
sudo apt-get install -y libcairo2-dev libgdk-pixbuf-2.0-dev libgirepository1.0-dev libglib2.0-dev librsvg2-dev pkg-config
gem install cairo rsvg2 hexapdf
```

On macOS with Homebrew:

```sh
brew install cairo gdk-pixbuf gobject-introspection librsvg pkg-config
gem install cairo rsvg2 hexapdf
```

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/showcase>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
