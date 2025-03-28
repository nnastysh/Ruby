class CreateClientMasterClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :client_master_classes do |t|
      t.integer :client_id
      t.integer :master_class_id
      t.date :booking_date

      t.timestamps
    end
  end
end
