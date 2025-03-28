class ChangePhoneToBigintInClientPhone < ActiveRecord::Migration[8.0]
  def change
    change_column :client_phone, :phone, :bigint
  end
end
