class RenameTypeColumnInTypeMks < ActiveRecord::Migration[8.0]
  def change
    rename_column :type_mks, :type, :type_name
  end
end

