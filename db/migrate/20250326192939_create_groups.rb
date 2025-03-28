class CreateGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :groups do |t|
      t.references :client_set_group, foreign_key: true # Додаємо зовнішній ключ
      t.string :group_name

      t.timestamps
    end
  end
end

