class AddUniqueIndexToRelatedProducts < ActiveRecord::Migration[8.1]
  def change
    add_index :related_products, [:product_id, :related_product_id], unique: true
  
    add_index :products, :created_at
    
    add_index :products, :name
  end
end
