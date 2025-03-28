class CreateTypeMks < ActiveRecord::Migration[8.0]
  def change
    create_table :type_mks do |t|
      t.string :type

      t.timestamps
    end
  end
end
