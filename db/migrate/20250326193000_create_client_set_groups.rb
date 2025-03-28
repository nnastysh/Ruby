class CreateClientSetGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :client_set_groups do |t|
      t.integer :clients

      t.timestamps
    end
  end
end

