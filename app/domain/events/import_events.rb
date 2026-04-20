module Events
  class ImportEvents
    include Command::Executable

    def call
      Events::Service.new.send(:import_events)
      Rails.cache.delete('all_events')
    end
  end
end