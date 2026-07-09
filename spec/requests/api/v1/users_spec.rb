require 'swagger_helper'

RSpec.describe "Api::V1::Users", type: :request do

  path '/api/v1/users/signup' do
    post 'Register a user' do
      tags 'Users'
      security [] 
      consumes 'application/json'
      parameter name: 'user', in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          password: {type: :string},
          role: { type: :number }
        },
        required: [ 'email', 'password', 'role' ]
      }
        
        response '201', 'registered successfully' do
          let(:Authorization) {nil}
          let(:user) { { user: { email: 'testem@gmail.com', password: "Password123", role: 0 } } }

          run_test!
        end
        response '422', 'invalid data' do
          let(:Authorization) { nil }
          before { create(:user, email: 'test@gmail.com') }
          let(:user) { { user: { email: 'test@gmail.com', password: "Password123", role: 0 } } }
          run_test!
        end
      end

    end
end
