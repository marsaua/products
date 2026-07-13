class Product < ApplicationRecord
    belongs_to :group

    validates :name, presence: true, length: { minimum: 2, maximum: 100 }
    validates :price, presence: true, numericality: { greater_than: 0 }

    has_one_attached :image
    has_many :related_product_links, class_name: "RelatedProduct", foreign_key: :product_id
    has_many :related_products, through: :related_product_links, source: :related_product

    after_create :clear_products_cache
    after_update :clear_products_cache
    after_destroy :clear_products_cache

    private
    def clear_products_cache
        Rails.cache.delete_matched("products/page/*")
    end
end
