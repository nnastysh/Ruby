class MasterClass < ApplicationRecord
  belongs_to :event
  belongs_to :city
  belongs_to :category_of_visitor
  belongs_to :holding_time
  belongs_to :type_mk
  belongs_to :format
  belongs_to :price
  belongs_to :language
  has_many :client_master_classes
end
