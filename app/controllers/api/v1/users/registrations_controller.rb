class Api::V1::Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  private

  def respond_with(current_user, _opts = {})
    if resource.persisted?
      token = request.env["warden-jwt_auth.token"]
      cookies.signed[:jwt] = {
        value: token,
        httponly: true,
        secure: Rails.env.production?
      }
      render json: {
        status: { code: 201, message: "Signed up successfully." },
        data: UserSerializer.new(current_user).serializable_hash[:data][:attributes]
      }, status: :created
    else
      render json: {
        status: { message: "User couldn't be created successfully. #{current_user.errors.full_messages.to_sentence}" }
      }, status: :unprocessable_entity
    end
  end
end
