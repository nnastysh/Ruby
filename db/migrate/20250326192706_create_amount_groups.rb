class CreateAmountGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :amount_groups do |t|
      t.integer :min
      t.integer :max

      t.timestamps
    end
  end
end
