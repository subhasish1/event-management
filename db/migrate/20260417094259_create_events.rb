class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :billetto_event_id
      t.integer :organiser_id
      t.string :organiser_name
      t.string :title
      t.text :description
      t.string :image_link
      t.datetime :start_time
      t.datetime :end_time
      t.string :location_name
      t.string :address_line
      t.string :city
      t.string :postal_code
      t.string :country
      t.string :state
      t.string :url

      t.timestamps
    end

    add_index :events, :billetto_event_id, unique: true
    add_index :events, :state  
  end
end
