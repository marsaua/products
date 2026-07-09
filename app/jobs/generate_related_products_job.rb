class GenerateRelatedProductsJob < ApplicationJob
  queue_as :default

  def perform(product_id)
    product = Product.find_by(id: product_id)
    return unless product
    
  
    all_products = Product.where.not(id: product_id)
    products_context = all_products.map { |p| "ID: #{p.id}, Name: #{p.name}" }.join("\n")
  
    prompt = <<~PROMPT
    Here are available products:
    #{products_context}
    
    Find 5 products most similar to: #{product.name}
    Respond with ONLY a JSON array of IDs, nothing else.
    Example: [8, 20, 24, 18, 35]
    If nothing matches: []
  PROMPT
  
  related_products = AiService.ask(prompt)
  json_match = related_products&.match(/\[[\d,\s]+\]/)
  return unless json_match
  ids = JSON.parse(json_match[0])
  
  # спочатку видаляємо старі
  RelatedProduct.where(product_id: product_id).destroy_all
  
  # потім створюємо нові
  ids.each do |related_id|
    next unless Product.exists?(related_id)
    next if related_id == product_id
  
    RelatedProduct.create(
      product_id: product_id,
      related_product_id: related_id
    )
  end
  end

end
