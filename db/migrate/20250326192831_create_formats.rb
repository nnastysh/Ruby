class CreateFormats < ActiveRecord::Migration[8.0]
  def change
    create_table :formats do |t|
      t.integer :languages_id
      t.string :format

      t.timestamps
    end
  end
end
