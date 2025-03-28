class RemoveClientSetGroupIdFromGroups < ActiveRecord::Migration[8.0]
  def change
    remove_column :groups, :client_set_group_id, :integer
  end
end
