class Language < ApplicationRecord
  has_many :formats
  has_many :master_classes
end
