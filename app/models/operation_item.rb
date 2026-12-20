class OperationItem < ApplicationRecord
  belongs_to :operation
  belongs_to :product
end
