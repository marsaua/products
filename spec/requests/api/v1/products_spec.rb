# spec/requests/api/v1/products_spec.rb
require 'swagger_helper'

RSpec.describe 'api/v1/products', type: :request do
  let(:group) { create(:group) }
  let(:product) { create(:product, group: group) }

  path '/api/v1/products' do
    get 'List all products' do
      tags 'Products'
      produces 'application/json'
      parameter name: :page, in: :query, schema: { type: :integer }, description: 'Page number'

      response '200', 'products found' do
        let(:user) { create(:user) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }
        let(:products) { create_list(:product, 3, group: group) }
        let(:page) { 1 }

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
                      name: { type: :string, minLength: 2 },
                      price: { type: :string, minimum: 0.01 },
                      description: { type: :string },
                      image: { type: :string },
                      group_id: { type: :string },
                      created_at: { type: :string },
                      updated_at: { type: :string }
                    }
                  }
                }
              }
            },
            meta: {
              type: :object,
              properties: {
                current_page: { type: :integer },
                total_pages: { type: :integer },
                total_count: { type: :integer }
              }
            }
          }
        run_test!
      end
    end

    post 'Create a product' do
      tags 'Products'
      consumes 'application/json'
      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          price: { type: :number },
          group_id: { type: :integer }
        },
        required: [ 'name', 'price' ]
      }

      response '201', 'product created' do
        let(:user) { create(:user, :admin) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }
        let(:product) { { name: 'Test', price: 10.0, group_id: group.id } }
        run_test!
      end

      response '403', 'forbidden for non-admin' do
        let(:user) { create(:user) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }
        let(:product) { { name: 'Test', price: 10.0, group_id: group.id } }
        run_test!
      end

      response '401', 'unauthorized without login' do
        let(:Authorization) { nil }
        let(:product) { { name: 'Test', price: 10.0, group_id: group.id } }
        run_test!
      end
    end
  end

  path '/api/v1/products/{id}' do
    parameter name: :id, in: :path, type: :string
    let(:Authorization) { "Bearer #{token_for(user)}" }
    let(:existing_product) { create(:product, group: group) }
    let(:id) { existing_product.id }

    get 'Show a product' do
      tags 'Products'
      produces 'application/json'

      response '200', 'product found' do
        let(:Authorization) { "Bearer #{token_for(user)}" }
        let(:user) { create(:user) }
        run_test!
      end

      response '404', 'product not found' do
        let(:Authorization) { "Bearer #{token_for(user)}" }
        let(:user) { create(:user) }
        let(:id) { 'invalid' }
        run_test!
      end
    end

    patch 'Update a product' do
      tags 'Products'
      consumes 'application/json'
      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          price: { type: :number }
        }
      }

      response '200', 'product updated' do
        let(:user) { create(:user, :admin) }
        let(:Authorization) { "Bearer #{token_for(user)}" }
        before { login_as(user) }
        let(:product) { { name: 'Updated name' } }
        run_test!
      end
    end

    delete 'Delete a product' do
      tags 'Products'

      response '204', 'product deleted' do
        let(:Authorization) { "Bearer #{token_for(user)}" }
        let(:user) { create(:user, :admin) }
        run_test!
      end
    end
  end
end
