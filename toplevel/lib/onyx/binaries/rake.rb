# frozen_string_literal: true

require "onyx/toplevel"

# Extends FileUtils with Onyx script helpers for Rake tasks.
module FileUtils
  # Thin DSL wrapper to call a script without spawning a shell.
  #
  # The script receives positional arguments through `ARGA` and keyword arguments through `ARGH`.
  #
  # @example Run a Onyx script from a Rake task
  #   onyx "drawings/card", "front", theme: :dark
  #
  # @param file [String] Onyx script file, with or without `.orb` extension
  # @param args [Array] positional arguments exposed to the script as `ARGA`
  # @param kwargs [Hash] keyword arguments exposed to the script as `ARGH`
  # @return [Onyx::Executor::Result] immutable execution result
  # @raise [Onyx::ArgumentError] when the script file cannot be found
  # @raise [Onyx::Executor::Error] when execution fails, so Rake stops dependent tasks
  # @see Onyx.execute_file
  def onyx(file, *args, **kwargs)
    result = Onyx::Executor.__send__(:execute_file, Onyx::F.existing!(file, [Onyx::EXTENSION])) do
      extend(Onyx)

      const_set(:ARGA, args.freeze)
      const_set(:ARGH, kwargs.freeze)
    end

    raise result.error if result.error?

    result
  end
end
