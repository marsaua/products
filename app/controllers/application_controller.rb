
class ApplicationController < ActionController::API
  include ActionController::Cookies
  before_action :configure_permitted_parameters, if: :devise_controller?

  def extract_token
    header = request.headers['Authorization']
    return header.split(' ').last if header&.start_with?('Bearer ')
    cookies.signed[:jwt]
  end

  def authenticate_user!
      token = extract_token
      unless token
        render json: { error: "Unauthorized" }, status: :unauthorized
        return
      end
  end
  protected

  def configure_permitted_parameters
      devise_parameter_sanitizer.permit(:sign_up, keys: %i[name avatar])
      devise_parameter_sanitizer.permit(:account_update, keys: %i[name avatar])
  end
  def current_user(*)
      return @current_user if @current_user
      token = extract_token
      return nil unless token
    
      secret = ENV['DEVISE_JWT_SECRET_KEY'] || Rails.application.secret_key_base
      payload = JWT.decode(token, secret).first
      @current_user = User.find_by(id: payload['sub'])
    rescue JWT::DecodeError
      nil
  end
  
    
end



