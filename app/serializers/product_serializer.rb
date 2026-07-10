class ProductSerializer
  include JSONAPI::Serializer

  attributes :name, :description, :price, :group_id

  attribute :group_name do |product|
    product.group&.name
  end

  attribute :image_url do |product|
    if product.image.attached?
      Rails.application.routes.url_helpers.rails_blob_url(product.image, only_path: true)
    else
      product.image_url
    end
  end
end
