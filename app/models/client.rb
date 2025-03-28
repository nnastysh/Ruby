class Client < ApplicationRecord
  belongs_to :group
  belongs_to :client_phone
  has_many :client_master_classes
  validates :email, uniqueness: true
end
