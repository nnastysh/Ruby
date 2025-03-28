class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.integer :city_id
      t.string :topic

      t.timestamps
    end
  end
end
