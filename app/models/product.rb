class Product < ApplicationRecord
  has_many :stocks, dependent: :destroy
  has_many :stores, through: :stocks
  has_many :operation_items, dependent: :restrict_with_error
end
