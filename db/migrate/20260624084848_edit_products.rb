class EditProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :name, :string, null: false
    add_column :products, :price, :decimal, null: false
    add_column :products, :image, :string
    add_column :products, :description, :text
    add_reference :products, :group, null: false, foreign_key: true

  end
end
