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
    
    # Calculate net balances for each participant
    balances = {}
    participants.each do |participant|
      balances[participant.id] = (spent[participant.id] || 0.0) - (owed[participant.id] || 0.0)
    end
    
    # Create working balances that we'll modify
    working_balances = balances.dup
    
    # Separate into payers (negative balance) and receivers (positive balance)
    # Sort by absolute value (largest debts/credits first)
    payers = participants.select { |p| working_balances[p.id] < -0.0001 }
                         .sort_by { |p| working_balances[p.id] }
    
    receivers = participants.select { |p| working_balances[p.id] > 0.0001 }
                            .sort_by { |p| -working_balances[p.id] }
    
    transactions = []
    
    # Two-pointer approach: match payers with receivers
    payer_index = 0
    receiver_index = 0
    
    while payer_index < payers.length && receiver_index < receivers.length
      payer = payers[payer_index]
      receiver = receivers[receiver_index]
      
      payer_balance = working_balances[payer.id]
      receiver_balance = working_balances[receiver.id]
      
      # Skip if either is already settled (shouldn't happen, but safety check)
      if payer_balance >= -0.0001
        payer_index += 1
        next
      end
      
      if receiver_balance <= 0.0001
        receiver_index += 1
        next
      end
      
      # Calculate payment amount (minimum of what payer owes and what receiver is owed)
      payment_amount = [-payer_balance, receiver_balance].min
      
      # Create transaction
      transactions << {
        from: payer,
        to: receiver,
        amount: payment_amount.round(2)
      }
      
      # Update working balances
      working_balances[payer.id] += payment_amount
      working_balances[receiver.id] -= payment_amount
      
      # Move to next payer if this payer is fully settled
      if working_balances[payer.id] >= -0.0001
        payer_index += 1
      end
      
      # Move to next receiver if this receiver is fully settled
      if working_balances[receiver.id] <= 0.0001
        receiver_index += 1
      end
    end
    
    transactions
  end
end

