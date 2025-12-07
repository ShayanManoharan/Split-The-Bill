class ExpensesController < ApplicationController
  before_action :set_trip
  before_action :set_expense, only: [:show, :edit, :update, :destroy]
  
  def index
    redirect_to @trip
  end
  
  def show
    redirect_to @trip
  end
  
  def new
    @expense = @trip.expenses.build
    @expense.date = Date.today
    @participants = @trip.participants.order(:name)
  end
  
  def create
    @expense = @trip.expenses.build(expense_params)
    @participants = @trip.participants.order(:name)
    
    if @expense.save
      # Create expense shares for selected participants
      if params[:shared_by_ids].present?
        params[:shared_by_ids].each do |participant_id|
          @expense.expense_shares.create(participant_id: participant_id)
        end
      end
      
      redirect_to @trip, notice: "Expense added successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    @participants = @trip.participants.order(:name)
    @selected_participant_ids = @expense.expense_shares.pluck(:participant_id)
  end
  
  def update
    @participants = @trip.participants.order(:name)
    
    if @expense.update(expense_params)
      # Update expense shares
      @expense.expense_shares.destroy_all
      if params[:shared_by_ids].present?
        params[:shared_by_ids].each do |participant_id|
          @expense.expense_shares.create(participant_id: participant_id)
        end
      end
      
      redirect_to @trip, notice: "Expense updated successfully!"
    else
      @selected_participant_ids = @expense.expense_shares.pluck(:participant_id)
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @expense.destroy
    redirect_to @trip, notice: "Expense deleted successfully!"
  end
  
  private
  
  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end
  
  def set_expense
    @expense = @trip.expenses.find(params[:id])
  end
  
  def expense_params
    params.require(:expense).permit(:description, :amount, :date, :paid_by_id)
  end
end

