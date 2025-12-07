class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :require_login
  
  private
  
  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end
  
  def require_login
    unless current_user
      redirect_to root_path, alert: "You must be logged in to access this page."
    end
  end
  
  helper_method :current_user
end

