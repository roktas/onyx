# frozen_string_literal: true

version = File.read(File.expand_path("../VERSION", __dir__)).strip

Gem::Specification.new do |s|
  s.name = "onyx-standard"
  s.author = "Recai Oktaş"
  s.email = "roktas@gmail.com"
  s.license = "GPL-3.0-or-later"
  s.version = version
  s.summary = "SVG element and attribute validation for Onyx."
  s.description = "Checks generated SVG against standard element and attribute rules."
  s.homepage = "https://onyx.alef.tr"
  s.files = Dir.chdir(__dir__) { Dir["CHANGELOG.md", "LICENSE", "README.md", "lib/**/*"].select { File.file?(it) } }
  s.required_ruby_version = ">= 4.0.0"
  s.metadata["changelog_uri"] = "https://github.com/roktas/onyx/blob/main/CHANGELOG.md"
  s.metadata["source_code_uri"] = "https://github.com/roktas/onyx/tree/main/standard"
  s.metadata["bug_tracker_uri"] = "https://github.com/roktas/onyx/issues"
  s.metadata["rubygems_mfa_required"] = "true"

  s.add_dependency("onyx-function", version)
end
