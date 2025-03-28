class CreateCategoryOfVisitors < ActiveRecord::Migration[8.0]
  def change
    create_table :category_of_visitors do |t|
      t.integer :amount_group_id
      t.string :categories

      t.timestamps
    end
  end
end
