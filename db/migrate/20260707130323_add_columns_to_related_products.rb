class AddColumnsToRelatedProducts < ActiveRecord::Migration[8.1]
  def change
    add_reference :related_products, :product, null: false, foreign_key: true
    add_reference :related_products, :related_product, null: false, foreign_key: { to_table: :products }
  end
end
