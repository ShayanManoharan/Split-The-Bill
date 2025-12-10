class ParticipantsController < ApplicationController
  before_action :set_trip
  before_action :set_participant, only: [:show, :edit, :update, :destroy]
  
  def index
    redirect_to @trip
  end
  
  def show
    redirect_to @trip
  end
  
  def new
    @participant = @trip.participants.build
  end
  
  def create
    @participant = @trip.participants.build(participant_params)
    
    if @participant.save
      redirect_to @trip, notice: "Participant added successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @participant.update(participant_params)
      redirect_to @trip, notice: "Participant updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    # Check if participant has any expenses (either as payer or through expense_shares)
    has_expenses = @trip.expenses.where(paid_by_id: @participant.id).exists? || 
                   @participant.expense_shares.exists?
    
    if has_expenses
      redirect_to @trip, alert: "Cannot delete participant with assigned expenses."
    else
      @participant.destroy
      redirect_to @trip, notice: "Participant removed."
    end
  end
  
  private
  
  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end
  
  def set_participant
    @participant = @trip.participants.find(params[:id])
  end
  
  def participant_params
    params.require(:participant).permit(:name)
  end
end

