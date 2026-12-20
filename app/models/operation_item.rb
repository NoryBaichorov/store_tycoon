class OperationItem < ApplicationRecord
  belongs_to :operation
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }
end
