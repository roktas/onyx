# frozen_string_literal: true

require "rubygems"
require "onyx/toplevel"

module Onyx
  # Locates the agent skill packaged for the installed Onyx version.
  # @api private
  module Skill
    extend self

    Error = Class.new(::Onyx::Error)

    def path
      spec = ::Gem::Specification.find_by_name("onyx-appendix", "= #{::Onyx::VERSION}")
      packaged = packaged_path(spec)
      # Package managers can replace a versioned gem path with their stable prefix.
      override = ENV.fetch("ONYX_SKILL", nil)
      target = override && !override.strip.empty? ? override : packaged
      path = ::File.expand_path(target)

      Error.("Onyx skill is unavailable at #{path}.") unless ::File.file?(::File.join(path, "SKILL.md"))

      path
    rescue ::Gem::MissingSpecError
      Error.("onyx-appendix #{::Onyx::VERSION} is not installed.")
    end

    private

    def packaged_path(spec)
      relative = spec.metadata["onyx_skill_path"]
      root = ::File.expand_path(spec.full_gem_path)
      path = ::File.expand_path(relative, root) if relative.is_a?(String) && !relative.empty?
      inside = path&.start_with?("#{root}#{::File::SEPARATOR}")

      Error.("onyx-appendix #{::Onyx::VERSION} does not declare a valid skill path.") unless inside

      path
    end
  end

  private_constant :Skill
end
