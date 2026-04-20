class AddUniqueIndexToBillettoEventIdOnEventReadModels < ActiveRecord::Migration[8.1]
  def change
    remove_index :event_read_models, :billetto_event_id
    add_index :event_read_models, :billetto_event_id, unique: true
  end
end
