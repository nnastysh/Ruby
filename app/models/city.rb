class City < ApplicationRecord
  has_many :events
  has_many :master_classes
end
