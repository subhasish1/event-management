class Event < ApplicationRecord
    validates :billetto_event_id, presence: true, uniqueness: true
    validates :title, presence: true

    scope :published, -> { where(state: 'published') }
end
