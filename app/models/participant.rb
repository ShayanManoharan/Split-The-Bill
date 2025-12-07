class Participant < ApplicationRecord
  belongs_to :trip
  has_many :expense_shares, dependent: :destroy
  has_many :expenses, through: :expense_shares
  
  validates :name, presence: true
end

