# lib/command/executable.rb
module Command
  module Executable
    def self.included(base)
      Command.registry[base] = {
        handler: base,
        method: :call
      }
    end
  end
end