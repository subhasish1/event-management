# lib/command.rb
module Command
  def self.registry
    @registry ||= {}
  end
end