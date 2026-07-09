class GenerateAllRelatedProductsJob < ApplicationJob
    queue_as :default
  
    def perform
      Product.find_each do |product|
        GenerateRelatedProductsJob.perform_later(product.id)
      end
    end
  end