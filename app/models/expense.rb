class Expense < ApplicationRecord
  belongs_to :trip
  belongs_to :paid_by, class_name: "Participant"
  has_many :expense_shares, dependent: :destroy
  
  validates :description, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :date, presence: true
  validates :paid_by_id, presence: true
end

