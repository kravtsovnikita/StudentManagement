class Grade < ApplicationRecord
  belongs_to :student
  belongs_to :discipline

  validates :average, numericality: { allow_nil: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }
end
