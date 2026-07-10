module AuthHelper
  def login_as(user, password: "password123")
    post "/api/v1/users/login",
         params: { user: { email: user.email, password: password } }.to_json,
         headers: { "Content-Type" => "application/json" }
  end

  def token_for(user)
    secret = ENV['DEVISE_JWT_SECRET_KEY'] || Rails.application.secret_key_base
    payload = {
      jti: SecureRandom.uuid,
      sub: user.id.to_s,
      scp: 'user',
      aud: nil,
      iat: Time.now.to_i,
      exp: 30.minutes.from_now.to_i
    }
    JWT.encode(payload, secret)
  end
end
