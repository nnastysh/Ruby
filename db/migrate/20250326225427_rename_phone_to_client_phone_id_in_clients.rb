class RenamePhoneToClientPhoneIdInClients < ActiveRecord::Migration[8.0]
  def change
    rename_column :clients, :phone, :client_phone_id
  end
end
