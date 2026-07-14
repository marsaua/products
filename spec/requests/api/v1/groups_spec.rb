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
                      name: { type: :string }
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
    post 'Create a group' do
      tags 'Groups'
      security [ { bearerAuth: [] } ]
      consumes 'application/json'
      parameter name: :group, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string }
        },
        required: [ 'name' ]
      }

      response '201', 'group created' do
        let(:user) { create(:user, :admin) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        let(:group) { { name: 'Test Group' } }
        run_test!
      end

      response '403', 'forbidden for non-admin' do
        let(:user) { create(:user) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }
        let(:group) { { name: 'Test' } }
        run_test!
      end

      response '401', 'unauthorized' do
        let(:Authorization) { nil }
        let(:group) { { name: 'Test Group' } }
        run_test!
      end
    end

    path '/api/v1/groups/{id}' do
      parameter name: :id, in: :path, type: :string
      let(:Authorization) { "Bearer #{token_for(user)}" }
      let(:existing_group) { create(:group) }
      let(:id) { existing_group.id }

      get 'Show a group' do
        tags 'Groups'
        produces 'application/json'
        parameter name: :query, in: :query, type: :string, required: false

        response '200', 'group found' do
          let(:Authorization) { "Bearer #{token_for(user)}" }
          let(:user) { create(:user) }
          before { create_list(:product, 3, group: existing_group) }

          schema type: :object,
            properties: {
              group: { type: :object },
              products: { type: :object }
            }
          run_test!
        end

        response '200', 'group found with filter' do
          let(:user) { create(:user) }
          let(:Authorization) { "Bearer #{token_for(user)}" }
          let(:query) { 'boot' }
          before { create(:product, name: 'Boot', group: existing_group) }
          run_test!
        end

        response '404', 'group not found' do
          let(:Authorization) { "Bearer #{token_for(user)}" }
          let(:user) { create(:user) }
          let(:id) { 'invalid' }

          run_test!
        end

        response '401', 'unauthorized' do
          let(:Authorization) { nil }
          run_test!
        end
      end
      patch 'Update a group' do
        tags 'Groups'
        consumes 'application/json'
        parameter name: :group, in: :body, schema: {
          type: :object,
          properties: {
            name: { type: :string }
          }
        }
        response '200', 'group updated' do
          let(:user) { create(:user, :admin) }
          let(:Authorization) { "Bearer #{token_for(user)}" }
          before { login_as(user) }
          let(:group) { { name: 'Updated name' } }
          run_test!
        end

        delete 'Delete a group' do
          tags 'Groups'

          response '204', 'group deleted' do
            let(:Authorization) { "Bearer #{token_for(user)}" }
            let(:user) { create(:user, :admin) }
            run_test!
          end
        end
      end
    end
  end
end
