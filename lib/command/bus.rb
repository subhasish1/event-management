# lib/command/bus.rb
module Command
  class Bus
    def call(command)
      entry = Command.registry[command.class]

      raise "No handler registered for #{command.class}" unless entry

      handler_class = entry[:handler]
      method = entry[:method]

      handler = handler_class.new
      handler.public_send(method, command)
    end
  end
end