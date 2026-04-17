# lib/command/handler.rb
module Command
  module Handler
    def self.included(base)
      base.extend(ClassMethods)
    end

    module ClassMethods
      def handles(command_class, method_name)
        Command.registry[command_class] = {
          handler: self,
          method: method_name
        }
      end
    end
  end
end