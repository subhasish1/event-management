module Events
  class Service

    include Command::Handler

    handles ImportEvents, :import_events

    def initialize(adapter: Rails.configuration.billetto)
      @adapter = adapter
    end

    private

    attr_reader :adapter

    def import_events(_command = nil)
      events = adapter.fetch_events

      persist_events(events)
      sync_read_model
    rescue => e
      Rails.logger.error("[Billetto] Import failed: #{e.message}")
      raise
    end


    def persist_events(events)
      Event.transaction do
        Event.upsert_all(
          events.map { |event| transform_event(event) },
          unique_by: :billetto_event_id
        )
      end
    end

    def transform_event(event)
      {
        billetto_event_id: event['id'],
        title: event['title'],
        description: event['description'],
        image_link: event['image_link'],
        start_time: event['startdate'],
        end_time: event['enddate'],
        location_name: event.dig('location', 'location_name'),
        address_line: event.dig('location', 'address_line'),
        city: event.dig('location', 'city'),
        postal_code: event.dig('location', 'postal_code'),
        country: event.dig('location', 'country'),
        organiser_id: event.dig('organiser', 'id'),
        organiser_name: event.dig('organiser', 'name'),
        state: event['state'],
        url: event['url']
      }
    end

    def sync_read_model
      Event.published.find_each do |event|
        EventReadModel.upsert({
          billetto_event_id: event.billetto_event_id,
          title: event.title,
          description: event.description,
          image_link: event.image_link,
          start_time: event.start_time,
          location_name: event.location_name
        }, unique_by: :billetto_event_id)
      end
    end
  end
end