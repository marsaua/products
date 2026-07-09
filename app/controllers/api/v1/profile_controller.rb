module Api
    module V1
      class ProfileController < ApplicationController
        before_action :authenticate_user!
  
        def show
          puts "CURRENT USER: #{current_user.inspect}"

          render json: UserSerializer.new(current_user).serializable_hash
        end
      end
    end
  end