class DropProductRecommendations < ActiveRecord::Migration[8.1]
  def change
    drop_table :product_recommendations
  end
end
