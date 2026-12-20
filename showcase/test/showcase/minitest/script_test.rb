# frozen_string_literal: true

require "tmpdir"

require_relative "../../test_helper"

require "onyx/showcase/minitest"

module Onyx
  module Showcase
    module Test
      class ScriptTest < Minitest::Test
        def test_script_exposes_related_paths
          Dir.mktmpdir do |dir|
            file = executable(File.join(dir, "sample.orb"))
            script = Script.new(file)

            [
              File.expand_path(file),
              script.file,
              dir,
              script.dir,
              "sample.orb",
              script.file!,
              "sample",
              script.name,
              File.join(dir, "sample.svg"),
              script.svg,
              "sample.svg",
              script.svg!,
              File.join(dir, "sample.yml"),
              script.yml,
              File.basename(dir),
              script.suite
            ].each_slice(2) { |expected, actual| assert_equal(expected, actual) }
          end
        end

        def test_script_rejects_missing_file
          error = assert_raises(ArgumentError) { Script.new("/no/such/file.orb") }

          assert_match(/No such file/, error.message)
        end

        def test_script_rejects_non_executable_file
          Dir.mktmpdir do |dir|
            file = File.join(dir, "sample.orb")
            File.write(file, "")

            error = assert_raises(ArgumentError) { Script.new(file) }

            assert_match(/Not an executable/, error.message)
          end
        end

        private

        def executable(file)
          File.write(file, "")
          File.chmod(0o755, file)
          file
        end
      end
    end
  end
end
