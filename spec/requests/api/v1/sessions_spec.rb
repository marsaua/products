require 'swagger_helper'

RSpec.describe "Api::V1::Users", type: :request do
  path '/api/v1/users/login' do

    post 'Login a user' do
      tags 'Sessions'
      security [] 
      consumes 'application/json'
      parameter name: 'user', in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: {type: :string},
        },
        required: [ 'email', 'password' ]
      }

      response '200', 'login successfully' do
        let(:Authorization) {nil}
        before { create(:user, email: 'testem@gmail.com', password: 'Password123') }
        let(:user) { { user: { email: 'testem@gmail.com', password: "Password123" } } }

        run_test!
      end

      response '401', 'invalid password' do
        let(:Authorization) { nil }
        before { create(:user, email: 'test@gmail.com', password: "Password123") }
        let(:user) { { user: { email: 'test@gmail.com', password: "Password124" } } }
        run_test!
      end

    end

    
    
  end
  path '/api/v1/users/logout' do

    delete 'Logout a user' do
      tags 'Sessions'
      consumes 'application/json'

      response '200', 'logout successfully' do
        let(:user) { create(:user) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }

        run_test!
      end

      response '401', 'no token' do
        let(:Authorization) { nil }
        run_test!
      end

    end
  end
end
