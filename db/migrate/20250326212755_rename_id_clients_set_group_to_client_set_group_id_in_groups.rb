class RenameIdClientsSetGroupToClientSetGroupIdInGroups < ActiveRecord::Migration[8.0]
  def change
    rename_column :groups, :id_clients_set_group, :client_set_group_id
  end
end
