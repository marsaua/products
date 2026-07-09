class CreateProductRecommendations < ActiveRecord::Migration[8.1]
  def change
    create_table :product_recommendations do |t|
      t.references :product, null: false, foreign_key: true
      t.references :recommended_product, null: false, foreign_key: { to_table: :products }

      t.timestamps
    end
  end
end
