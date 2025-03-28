class CreatePrices < ActiveRecord::Migration[8.0]
  def change
    create_table :prices do |t|
      t.decimal :price

      t.timestamps
    end
  end
end
