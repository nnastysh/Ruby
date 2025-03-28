class CreateMasterClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :master_classes do |t|
      t.integer :events_id
      t.integer :cities_id
      t.integer :categories_of_visitors_id
      t.integer :types_mk_id
      t.integer :formats_id
      t.integer :holding_time_id
      t.integer :prices_id
      t.integer :languages_id

      t.timestamps
    end
  end
end
