class Trip < ApplicationRecord
  belongs_to :user
  has_many :participants, dependent: :destroy
  has_many :expenses, dependent: :destroy
  
  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :date_order
  
  def date_order
    return unless start_date && end_date
    errors.add(:end_date, "must be after start date") if end_date < start_date
  end
  
  def total_spent_per_participant
    result = {}
    participants.each { |p| result[p.id] = 0.0 }
    
    expenses.each do |expense|
      participant_id = expense.paid_by_id
      result[participant_id] = (result[participant_id] || 0.0) + expense.amount
    end
    
    result
  end
  
  def total_owed_per_participant
    result = {}
    participants.each { |p| result[p.id] = 0.0 }
    
    expenses.each do |expense|
      shares = expense.expense_shares
      next if shares.empty?
      
      amount_per_share = expense.amount / shares.count
      
      shares.each do |share|
        participant_id = share.participant_id
        result[participant_id] = (result[participant_id] || 0.0) + amount_per_share
      end
    end
    
    result
  end
  
  def settlement_transactions
    spent = total_spent_per_participant
    owed = total_owed_per_participant
    
    balances = {}
    participants.each do |participant|
      balances[participant.id] = (spent[participant.id] || 0.0) - (owed[participant.id] || 0.0)
    end
    
    creditors = balances.select { |_, balance| balance > 0 }.sort_by { |_, balance| -balance }
    debtors = balances.select { |_, balance| balance < 0 }.sort_by { |_, balance| balance }
    
    transactions = []
    
    debtors.each do |debtor_id, debtor_balance|
      remaining_debt = -debtor_balance
      
      creditors.each do |creditor_id, creditor_balance|
        break if remaining_debt <= 0.0001
        
        if creditor_balance > 0.0001
          payment = [remaining_debt, creditor_balance].min
          
          debtor = participants.find(debtor_id)
          creditor = participants.find(creditor_id)
          
          transactions << {
            from: debtor,
            to: creditor,
            amount: payment.round(2)
          }
          
          remaining_debt -= payment
          balances[creditor_id] -= payment
        end
      end
    end
    
    transactions
  end
end

