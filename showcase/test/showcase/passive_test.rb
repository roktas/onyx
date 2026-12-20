# frozen_string_literal: true

require "open3"
require "rbconfig"
require "tmpdir"

require_relative "../test_helper"

module Onyx
  module Showcase
    class PassiveTest < Minitest::Test
      def test_save_redirects_output
        Dir.mktmpdir do |directory|
          destination = File.join(directory, "badge.svg")
          script = File.join(directory, "badge.orb")
          File.write(
            script,
            <<~ONYX
              SVG { rect width: 1, height: 1 }.Save default: #{destination.dump}, backup_suffix: ".bak"
            ONYX
          )
          F.sh!("onyx", script)
          expected = File.read(destination)
          File.unlink(destination)
          output, error, status = Open3.capture3("onyx", "-r", "onyx/showcase/passive", script)

          assert(status.success?, error)
          assert_equal(expected, output)
          refute_path_exists(destination)
        end
      end

      def test_passive_loads_standalone_before_graphics
        load_paths = [
          File.expand_path("../../lib", __dir__),
          File.expand_path("../../../graphics/lib", __dir__),
          File.expand_path("../../../function/lib", __dir__)
        ].flat_map { ["-I", it] }

        out, err, status = Open3.capture3(
          RbConfig.ruby,
          *load_paths,
          "-e",
          "require \"onyx/showcase/passive\"; require \"onyx/graphics\"; puts Onyx::Graphics::Document::Base.superclass"
        )

        assert_predicate(status, :success?, err)
        assert_empty(err)
        assert_equal("Onyx::Graphics::Document::Proto\n", out)
      end
    end
  end
end
