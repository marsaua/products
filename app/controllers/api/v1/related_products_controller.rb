module Api
    module V1
        class RelatedProductsController < ApplicationController
            def index
                product = Product.find(params[:product_id])
                related = product.related_products
                render json: ProductSerializer.new(related).serializable_hash
              end

            def create
            end
        end
    end
end
