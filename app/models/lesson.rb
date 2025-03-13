class Lesson < ApplicationRecord
  validates :date, :time_slot, :subject, presence: true
end
