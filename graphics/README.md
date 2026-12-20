# Onyx Graphics

Onyx Graphics implements the SVG DSL, document profiles, and rendering.

## Install

```ruby
gem "onyx-graphics", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/graphics"
```

## Require

```ruby
require "onyx/graphics"
```

## Example

```ruby
doc = Onyx::Graphics.SVG(:minimal) { rect width: 3, height: 5 }
puts doc.Render
```

This focused gem exposes `Onyx::Graphics.SVG` and lowercase component constructors. Install the umbrella `onyx-toplevel` gem
when you need the global `SVG` facade or the `.orb` script runner.

## Document RDF and PDF XMP

Use `License` on an `:inkscape` document to author root RDF metadata:

```ruby
doc = Onyx::Graphics.SVG :inkscape, width: 40, height: 30 do
  rect width: 20, height: 10
  License title: "Stroke Practice", description: "Printable practice sheets.",
    creator: "A. Creator", rights: "Copyright © 2026 A. Creator. All rights reserved."
end

doc.PDF "practice.pdf" # requires onyx-sundries and optional export tools
```

`License` accepts `title`, `description`, `creator`, `publisher`, `date`, `language`, `rights`, and an optional license
URL (no license is assigned unless supplied). Use `License_CC_*` helpers for Creative Commons licenses.

When exporting PDFs through `onyx-sundries`, Onyx transfers document-root RDF to PDF XMP (keeping nested artwork
metadata local and never inferring dates or license terms). That transfer lazily requires `nokogiri` and `hexapdf`.

## PDF page metadata and controls

`Imprint` attaches a deeply frozen producer declaration to an SVG document without changing its SVG or loading a PDF
backend:

```ruby
doc = Onyx::Graphics.SVG width: 20, height: 20 do
  g id: "outline" do
    rect width: 10, height: 10, fill: "none", stroke: "black"
  end
  Imprint do
    Page name: "Practice", tags: ["practice"]
    Target "ink", selectors: ["#outline"]
    Param "display", targets: ["ink"], property: "display",
      schema: {type: "string", enum: %w[inline none]}
    Param "opacity", targets: ["ink"], property: "stroke-opacity",
      schema: {type: "number", minimum: 0, maximum: 1}
    Group "Ink", parameters: ["opacity"]
    Profiles "print", name: "Printer", parameters: ["opacity"], profiles: [
      {id: "original", name: "Original", overrides: {}},
      {id: "light", name: "Light", overrides: {opacity: 0.4}}
    ]
  end
end

doc.Imprint # deeply frozen Hash with JSON String keys
doc.PDF "drawing.pdf" # requires onyx-sundries (uses Toji when available)
doc.PDF "prepared.pdf", fallback: false
```

- `Imprint` supports `Page` (`name:`, `tags:`, usable alone), `Target` (`selectors:`, optional `fill: true`,
  `display: "none"`), `Param` (`targets:`, `property:`, `schema:`, optional `value:`), `Group`, and `Profiles`.
- `doc.Imprint hash` accepts a Hash directly; invalid declarations raise `Onyx::ArgumentError` before export.
- Document copies safely share an immutable declaration, and separate documents keep separate declarations.
- Calling `doc.PDF` or `doc.PNG` lazily requires `onyx-sundries` (raising `Onyx::MissingComponentError` if absent).
  See the [Output guide](https://onyx.alef.tr/output/#editable-pdf) and the
  [Toji 1.0.0 declaration contract](https://github.com/roktas/toji/blob/v1.0.0/doc/spec/lib.md#svg-declarations)
  for prepared export, `preview:` thumbnails, and fallback behavior.

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

This gem needs only Ruby and its Ruby dependencies for SVG construction and rendering. Using `doc.PDF` or `doc.PNG`
requires `onyx-sundries` and its optional export tools.

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/graphics>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
