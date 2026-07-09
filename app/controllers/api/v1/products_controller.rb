module Api
  module V1
    class ProductsController < ApplicationController
      before_action :set_product, only: %i[ show update destroy ]

      # GET /products
      def index
        cache_key = "products/page/#{params[:page] || 1}"
        
        result = Rails.cache.fetch(cache_key, expires_in: 1.hour) do
          products = Product.includes(:group).order(created_at: :desc).page(params[:page]).per(10)
          {
            data: ProductSerializer.new(products).serializable_hash[:data],
            meta: {
              current_page: products.current_page,
              total_pages: products.total_pages,
              total_count: products.total_count
            }
          }
        end
        
        render json: result
      end

      # GET /products/1
      def show
        render json: ProductSerializer.new(@product).serializable_hash
      end

      # POST /products
      def create
        unless current_user
          render json: { error: "Unauthorized" }, status: :unauthorized
          return
        end
      
        unless current_user.admin?
          render json: { error: "Forbidden" }, status: :forbidden
          return
        end
      
        @product = Product.new(product_params)
        if @product.save
          GenerateProductDescriptionJob.perform_later(@product.id)
          render json: ProductSerializer.new(@product).serializable_hash, status: :created
        else
          render json: @product.errors, status: :unprocessable_content
        end
      end

      # PATCH/PUT /products/1
      def update
        if @product.update(product_params)
          render json: @product
        else
          render json: @product.errors, status: :unprocessable_content
        end
      end

      # DELETE /products/1
      def destroy
        @product.destroy!
        head :no_content
      end

      def search
        query = params[:query]
        products = Product.all
        result = ::AiService.search(query, products)
        
        if result.nil?
          render json: { error: "AI service unavailable" }, status: :service_unavailable
          return
        end
      
        ids = JSON.parse(result)
        render json: ProductSerializer.new(Product.where(id: ids)).serializable_hash
      end
      private
        # Use callbacks to share common setup or constraints between actions.
        def set_product
          @product = Product.find(params.expect(:id))
        end

        # Only allow a list of trusted parameters through.
        def product_params
          if params[:product].present?
            params.require(:product).permit(:name, :description, :price, :image, :group_id)
          else
            params.permit(:name, :description, :price, :image, :group_id)
          end
        end
    end
  end
end

