module Api
  module V1
    class GroupsController < ApplicationController
      before_action :authenticate_user!
      before_action :set_group, only: %i[ show update destroy ]

      # GET /groups
      def index
        @groups = Group.all
        render json: GroupSerializer.new(@groups).serializable_hash
      end

      # GET /groups/1
      def show
        products = @group.products
        products = products.where("name LIKE ?", "%#{params[:query]}%") if params[:query].present?

        render json: {
          group: GroupSerializer.new(@group).serializable_hash,
          products: ProductSerializer.new(products).serializable_hash
        }
      end

      # POST /groups
      def create
        unless current_user
          render json: { error: "Unauthorized" }, status: :unauthorized
          return
        end

        unless current_user.admin?
          render json: { error: "Forbidden" }, status: :forbidden
          return
        end

        @group = Group.new(group_params)
        if @group.save
          render json: {
            data: GroupSerializer.new(@group).serializable_hash,
            notice: "Group created successfully"
          }, status: :created
        else
          render json: @group.errors, status: :unprocessable_content
        end
      end

      # PATCH/PUT /groups/1
      def update
        if @group.update(group_params)
          render json: @group
        else
          render json: @group.errors, status: :unprocessable_content
        end
      end

      # DELETE /groups/1
      def destroy
        if @group.products.exists?
          render json: { error: "Cannot delete group with existing products" }, status: :unprocessable_content
          return
        end

        @group.destroy!
        head :no_content
      end

      private
        # Use callbacks to share common setup or constraints between actions.
        def set_group
          @group = Group.find(params.expect(:id))
        end

        # Only allow a list of trusted parameters through.
        def group_params
          if params[:group].present?
            params.require(:group).permit(:name)
          else
            params.permit(:name)
          end
        end
    end
  end
end
