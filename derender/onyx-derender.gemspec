# frozen_string_literal: true

version = File.read(File.expand_path("../VERSION", __dir__)).strip

Gem::Specification.new do |s|
  s.name = "onyx-derender"
  s.author = "Recai Oktaş"
  s.email = "roktas@gmail.com"
  s.license = "GPL-3.0-or-later"
  s.version = version
  s.summary = "SVG-to-Onyx source conversion."
  s.description = "Converts SVG or XML trees into Onyx DSL source."
  s.homepage = "https://onyx.alef.tr"
  s.files = Dir.chdir(__dir__) { Dir["CHANGELOG.md", "LICENSE", "README.md", "lib/**/*"].select { File.file?(it) } }
  s.executables = ["imus"]
  s.required_ruby_version = ">= 4.0.0"
  s.metadata["changelog_uri"] = "https://github.com/roktas/onyx/blob/main/CHANGELOG.md"
  s.metadata["source_code_uri"] = "https://github.com/roktas/onyx/tree/main/derender"
  s.metadata["bug_tracker_uri"] = "https://github.com/roktas/onyx/issues"
  s.metadata["rubygems_mfa_required"] = "true"

  s.add_dependency("onyx-function", version)
  s.add_dependency("onyx-graphics", version)

  s.add_dependency("css_parser", "~> 3.5")
  s.add_dependency("nokogiri", "~> 1.18")
  s.add_dependency("rufo", "~> 0.18")
end
