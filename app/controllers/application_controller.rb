class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  def current_user
    @current_user ||= User.first || User.create!(email: "test@example.com")
  end
  helper_method :current_user
end

