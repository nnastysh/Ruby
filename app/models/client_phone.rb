class ClientPhone < ApplicationRecord
  self.table_name = "client_phone" # Нова назва таблиці
  validates :phone, numericality: { only_integer: true }, uniqueness: true
  has_many :clients
end
