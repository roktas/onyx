# frozen_string_literal: true

require "open3"
require "rbconfig"

require_relative "../test_helper"

module Onyx
  module Showcase
    class StandaloneTest < Minitest::Test
      def test_dark_support_entrypoint_loads_standalone
        script = <<~RUBY
          require "onyx/showcase/dark"

          dark = Onyx::Showcase.const_get(:Dark, false)

          begin
            dark.apply("fill: 'black'", {"yellow" => "purple"})
          rescue => error
            puts "\#{error.class}:\#{error.message}"
          end
        RUBY

        out, err, status = Open3.capture3(RbConfig.ruby, *load_path, "-e", script)

        assert_predicate(status, :success?, err)
        assert_empty(err)
        assert_equal("Onyx::ArgumentError:Unapplied dark mapping(s): yellow\n", out)
      end

      def test_showcase_support_is_explicit_and_standalone
        script = <<~RUBY
          require "onyx/showcase"

          puts "entrypoint:\#{Onyx::Showcase.const_defined?(:Dark, false)}:\#{Onyx::Showcase.const_defined?(:Test, false)}"

          require "onyx/showcase/dark"
          require "onyx/showcase/minitest"

          dark = Onyx::Showcase.const_get(:Dark, false)
          test = Onyx::Showcase.const_get(:Test, false)

          puts dark.apply("fill: 'black'", {"black" => "white"})

          begin
            dark.apply("fill: 'black'", {"yellow" => "purple"})
          rescue => error
            puts "dark:\#{error.class}:\#{error.message}"
          end

          begin
            test::Script.new("/no/such/showcase.orb")
          rescue => error
            puts "script:\#{error.class}:\#{error.message}"
          end
        RUBY

        out, err, status = Open3.capture3(RbConfig.ruby, *load_path, "-e", script)

        assert_predicate(status, :success?, err)
        assert_empty(err)
        assert_includes(out, "entrypoint:false:false")
        assert_includes(out, "fill: 'white'")
        assert_includes(out, "dark:Onyx::ArgumentError:Unapplied dark mapping(s): yellow")
        assert_includes(out, "script:Onyx::ArgumentError:No such file: /no/such/showcase.orb")
      end

      private

      def load_path
        components = %w[function standard geometry graphics derender sundries toplevel showcase]
        components.flat_map { ["-I", File.expand_path("../../../#{it}/lib", __dir__)] }
      end
    end
  end
end
