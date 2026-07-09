require 'swagger_helper'

RSpec.describe 'api/v1/groups', type: :request do

  path '/api/v1/groups' do
    get 'List all groups' do
      tags 'Groups'
      produces 'application/json'

      response '200', 'groups found' do
        let(:user) { create(:user) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before do
          login_as(user)
          create_list(:group, 3)
        end

        schema type: :object,
          properties: {
            data: {
              type: :array,
              items: {
                type: :object,
                properties: {
                  id: { type: :string },
                  type: { type: :string },
                  attributes: {
                    type: :object,
                    properties: {
                      name: { type: :string },
                    }
                  }
                }
              }
            }
          }
        run_test!
      end

      response '401', 'unauthorized without login' do
        let(:Authorization) { nil }
        run_test!
      end
    end
  end
end