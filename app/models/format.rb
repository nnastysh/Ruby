class Format < ApplicationRecord
  belongs_to :language
  has_many :master_classes
end
