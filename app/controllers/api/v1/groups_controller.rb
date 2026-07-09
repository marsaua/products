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
        render json: @group
      end

      # POST /groups
      def create
        @group = Group.new(group_params)
      
        if @group.save
          render json: GroupSerializer.new(@group).serializable_hash, status: :created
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
        render json: { notice: "Group deleted successfully" }, status: :ok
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
