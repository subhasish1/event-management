class EventReadModel < ApplicationRecord
    self.table_name = "event_read_models"
    
    validates :billetto_event_id, presence: true, uniqueness: true
    
end
