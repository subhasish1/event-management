class EventsController < ApplicationController

    def index
        @events = Rails.cache.fetch("all_events", expires_in: 5.minutes) do 
                    EventReadModel.order(:start_time).to_a
                end
    end
end
