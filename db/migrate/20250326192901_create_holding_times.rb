class CreateHoldingTimes < ActiveRecord::Migration[8.0]
  def change
    create_table :holding_times do |t|
      t.time :time
      t.date :day

      t.timestamps
    end
  end
end
