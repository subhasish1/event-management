class CreateEventReadModels < ActiveRecord::Migration[8.1]
  def change
    create_table :event_read_models do |t|
      t.string :billetto_event_id
      t.integer :organiser_id
      t.string :organiser_name
      t.string :title
      t.text :description
      t.string :image_link
      t.datetime :start_time
      t.string :location_name

      t.timestamps
    end

    add_index :event_read_models, :billetto_event_id
  end
end
