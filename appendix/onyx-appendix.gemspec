# frozen_string_literal: true

version = File.read(File.expand_path("../VERSION", __dir__)).strip

Gem::Specification.new do |s|
  s.name = "onyx-appendix"
  s.author = "Recai Oktaş"
  s.email = "roktas@gmail.com"
  s.license = "GPL-3.0-or-later"
  s.version = version
  s.summary = "Development extras for the Onyx SVG DSL."
  s.description = "Packages the Onyx agent skill and RuboCop rules for readable .orb source."
  s.homepage = "https://onyx.alef.tr"
  s.files = Dir.chdir(__dir__) do
    Dir["CHANGELOG.md", "LICENSE", "README.md", "agents/**/*", "lib/**/*", "rubocop/**/*"].select { File.file?(it) }
  end
  s.required_ruby_version = ">= 4.0.0"
  s.metadata["changelog_uri"] = "https://github.com/roktas/onyx/blob/main/CHANGELOG.md"
  s.metadata["source_code_uri"] = "https://github.com/roktas/onyx/tree/main/appendix"
  s.metadata["bug_tracker_uri"] = "https://github.com/roktas/onyx/issues"
  s.metadata["rubygems_mfa_required"] = "true"
  s.metadata["default_lint_roller_plugin"] = "RuboCop::Onyx::Plugin"
  s.metadata["onyx_skill_path"] = "agents/skills/onyx"

  s.add_dependency("lint_roller", "~> 1.1")
  s.add_dependency("rubocop", ">= 1.72.2", "< 2.0")
end
