class RenameClientSetGroupToClientPhone < ActiveRecord::Migration[8.0]
  def change
    rename_table :client_set_groups, :client_phone
    rename_column :client_phone, :clients, :phone
  end
end
