class ExpenseShare < ApplicationRecord
  belongs_to :expense
  belongs_to :participant
  
  validates :expense_id, presence: true
  validates :participant_id, presence: true
end

