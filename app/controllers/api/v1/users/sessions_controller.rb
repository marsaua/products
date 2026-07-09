
class Api::V1::Users::SessionsController < Devise::SessionsController
  include RackSessionsFix

  respond_to :json

  private
    def respond_with(current_user, _opts = {})
      token = request.env['warden-jwt_auth.token']
      puts "TOKEN: #{token.inspect}"
      
      cookies.signed[:jwt] = {
        value: token,
        httponly: true,
        secure: Rails.env.production?
      }
      
      render json: {
        status: { 
          code: 200, message: 'Logged in successfully.',
          data: { user: UserSerializer.new(current_user).serializable_hash[:data][:attributes] }
        }
      }, status: :ok
    end

    def respond_to_on_destroy(*)
      if cookies.signed[:jwt].present?
        cookies.delete(:jwt)
        render json: { status: 200, message: 'Logged out successfully.' }, status: :ok
      else
        render json: { error: "Not authenticated" }, status: :unauthorized
      end
    end
end