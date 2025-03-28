class ChangeDayToStringInHoldingTimes < ActiveRecord::Migration[8.0]
  def change
    change_column :holding_times, :day, :string
  end
end
