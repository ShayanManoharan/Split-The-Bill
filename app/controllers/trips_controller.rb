class TripsController < ApplicationController
  before_action :set_trip, only: [:show, :edit, :update, :destroy, :settlements]
  
  def index
    @trips = current_user.trips.order(created_at: :desc)
  end
  
  def show
    @participants = @trip.participants.order(:name)
    @expenses = @trip.expenses.order(date: :desc, created_at: :desc)
    @spent = @trip.total_spent_per_participant
    @owed = @trip.total_owed_per_participant
    @settlements = @trip.settlement_transactions
  end
  
  def new
    @trip = current_user.trips.build
  end
  
  def create
    @trip = current_user.trips.build(trip_params)
    
    if @trip.save
      redirect_to @trip, notice: "Trip created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @trip.update(trip_params)
      redirect_to @trip, notice: "Trip updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @trip.destroy
    redirect_to trips_path, notice: "Trip deleted successfully!"
  end
  
  def settlements
    @participants = @trip.participants.order(:name)
    @spent = @trip.total_spent_per_participant
    @owed = @trip.total_owed_per_participant
    @settlements = @trip.settlement_transactions
  end
  
  private
  
  def set_trip
    @trip = current_user.trips.find(params[:id])
  end
  
  def trip_params
    params.require(:trip).permit(:name, :start_date, :end_date)
  end
end

