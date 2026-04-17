require Rails.root.join("lib/command")
require Rails.root.join("lib/command/handler")
require Rails.root.join("lib/command/executable")
require Rails.root.join("lib/command/bus")

Rails.configuration.command_bus = Command::Bus.new