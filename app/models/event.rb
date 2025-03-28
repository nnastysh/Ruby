class Event < ApplicationRecord
    belongs_to :city
    has_many :master_classes
  end