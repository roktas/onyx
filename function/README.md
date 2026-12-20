# Onyx Function

Onyx Function contains the supported `Onyx::F` toolbox shared by Onyx components and advanced extensions. It is not
a general-purpose utility library. Nested helper modules organize the facade implementation and are not consumer
mixins.

## Install

```ruby
gem "onyx-function", git: "https://github.com/roktas/onyx.git", tag: "v1.0.0", require: "onyx/function"
```

## Require

```ruby
require "onyx/function"
```

## Example

```ruby
Onyx::F.with_precision(12) do
  Onyx::F.eq?(0.1 + 0.2, 0.3) # => true
end
```

The facade also provides `.orb` file discovery, generated-file output, argv-safe child processes, naming helpers,
and terminal status output. Use the linked API documentation for exact results and failure contracts.

## Ruby compatibility

Requires Ruby 4.0.0 or newer. CI verifies the development Ruby from `.ruby-version`.

## Native prerequisites

This gem needs only Ruby and its Ruby dependencies.

## Links

- Documentation: <https://onyx.alef.tr>
- API documentation: <https://onyx.alef.tr/api/ruby/>
- Source: <https://github.com/roktas/onyx/tree/main/function>
- Changelog: <https://github.com/roktas/onyx/blob/main/CHANGELOG.md>
