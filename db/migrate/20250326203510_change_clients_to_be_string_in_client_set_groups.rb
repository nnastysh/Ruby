class ChangeClientsToBeStringInClientSetGroups < ActiveRecord::Migration[8.0]
  def change
    change_column :client_set_groups, :clients, :string
  end
end
