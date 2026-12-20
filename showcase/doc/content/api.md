+++
title = "API"
weight = 23
[extra]
group = "Reference"
+++

Use the [DSL Catalog](@/dsl.md) to find drawing words. The [Ruby API reference](https://onyx.alef.tr/api/ruby/) lists
arguments, return values, and errors.

## Find the right reference

| Task                                   | Guide                       | Gem                                |
| -------------------------------------- | --------------------------- | ---------------------------------- |
| Run scripts or use the SVG facade      | [Usage](@/usage.md)         | `onyx-toplevel`                            |
| Build and extend SVG documents         | [Documents](@/documents.md) | `onyx-graphics`                    |
| Reuse drawing code                     | [Compose](@/compose.md)     | `onyx-graphics`, `onyx-toplevel`           |
| Convert, inspect, or import SVG/XML    | [Derender](@/derender.md)   | `onyx-derender`                    |
| Calculate geometry or hatch shapes     | [Geometry](@/geometry.md)   | `onyx-geometry`                    |
| Fit rulers, grids, or tiles            | [Layout](@/layout.md)       | `onyx-sundries`                    |
| Write SVG, PDF, or PNG                 | [Output](@/output.md)       | `onyx-graphics`, `onyx-sundries`   |
| Set numeric precision or run commands  | [Functions](@/functions.md) | `onyx-function`                    |

## Stability

The documented DSL, component references, and runnable examples form the public API. Internal constants, registries,
generated helpers, caches, and undocumented aliases can change without notice.

The [facade guide](@/usage.md#facade) explains the distinction between `SVG`, `SVG.`, and `SVG::` in library code.
Extensions can rely on documented `Onyx::F` methods and return values.

Pin the Onyx version when generated documents must be reproducible. Inspect the generated SVG after an upgrade.

## Component index

- [`onyx-toplevel`](https://onyx.alef.tr/api/ruby/Onyx.html) provides the full toolkit, including the `SVG` facade and script runner.
- [`onyx-graphics`](https://onyx.alef.tr/api/ruby/Onyx/Graphics.html) builds SVG documents and elements.
- [`onyx-standard`](https://onyx.alef.tr/api/ruby/Onyx/Standard.html) validates SVG elements and attributes.
- [`onyx-function`](https://onyx.alef.tr/api/ruby/Onyx/Function.html) provides the `Onyx::F` methods for extensions.
- [`onyx-geometry`](https://onyx.alef.tr/api/ruby/Onyx/Geometry.html) provides immutable geometry values.
- [`onyx-derender`](https://onyx.alef.tr/api/ruby/Onyx/Derender.html) parses SVG/XML and generates Onyx source.
- [`onyx-sundries`](https://onyx.alef.tr/api/ruby/Onyx/Sundries.html) provides grids, rulers, tiles, and export tools.
- [`onyx-appendix`](https://onyx.alef.tr/api/ruby/Onyx/Appendix.html) packages the agent skill and RuboCop rules for `.orb` files.
- [`onyx-showcase`](https://onyx.alef.tr/api/ruby/Onyx/Showcase.html) provides support code for the executable examples.

## LLM documentation

Use [llms.txt](https://onyx.alef.tr/llms.txt) for a concise site index, or
[llms-full.txt](https://onyx.alef.tr/llms-full.txt) for all guides, runnable examples, and the DSL catalog in one file.
Coding agents with local access can install the packaged skill reported by `onyx --skill`.
