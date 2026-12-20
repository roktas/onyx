+++
title = "Functions"
weight = 21
[extra]
group = "Reference"
+++

`Onyx::F` is the supported toolbox shared by Onyx components and advanced extensions. Use it before reimplementing
Onyx-specific numeric, discovery, command, naming, or status behavior. It is deliberately smaller than a
general-purpose utility library.

| Need                                                 | Start with                                      | Result or policy                           |
| ---------------------------------------------------- | ----------------------------------------------- | ------------------------------------------ |
| Degree-based trigonometry and approximate comparison | `sin`, `cos`, `eq?`, `approx`, `with_precision` | `Onyx::Function::Math.precision` is thread-local |
| Find a `.orb` file while walking upward            | `locate` or configurable `Onyx::Function::Locate` | immutable `Onyx::Function::Location`           |
| Compare or write generated files                     | `changed?`, `out`, `touch`                      | path or change status                            |
| Run an argv-safe child process                       | `sh` or success-requiring `sh!`                 | immutable `Onyx::Function::Shell::Result`        |
| Build Onyx-facing names                             | `demodulize`, `pluralize`                       | string                                     |
| Report build progress                                | `do`, `mayok`, `ok`, `notok`, `ui`              | status on standard error                   |

In ordinary library code, spell the facade as `Onyx::F`. Bare `F` is available to `.orb` scripts. It is also
available to receivers that include the top-level DSL. `require "onyx/function"` does not install a global `F`.

## Numeric work

Angles are in degrees. Precision belongs to the current thread. Use `with_precision` for a temporary policy. Pass
`precision:` for one comparison.

```ruby
Onyx::F.with_precision(3) do
  Onyx::F.cos(60)
  Onyx::F.approx(1.0 / 3)
end
```

## Commands

`sh` receives argv entries, not a shell command string. It captures both streams and returns a result after an
unsuccessful exit. Use `sh!` to raise `Onyx::Error` after an unsuccessful exit.

```ruby
require "rbconfig"

result = Onyx::F.sh(RbConfig.ruby, "-e", 'warn "invalid"; exit 3')
raise unless result.notok?
raise unless result.exit_code == 3
raise unless result.err == "invalid"
```

## File discovery

`locate` qualifies an extensionless name as `.orb` and searches from the given directory toward the filesystem root.
The returned location records both the matching file and the directory that supplied it.

```ruby
require "fileutils"

FileUtils.mkdir_p("project/drawings")
File.write("project/palette.orb", "COLORS = %w[black white]\n")

location = Onyx::F.locate("palette", "project/drawings")
raise unless location.slug == "palette.orb"
raise unless location.dir == File.expand_path("project")
```

Use `Onyx::Function::Locate` directly to search without adding the `.orb` extension. It also supports several candidates,
exclusions, and a custom matcher. The [API reference](https://onyx.alef.tr/api/ruby/) documents facade
methods, return values, and failure contracts.
