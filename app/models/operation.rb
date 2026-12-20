class Operation < ApplicationRecord
  belongs_to :store
  has_many :operation_items, dependent: :restrict_with_error
end
