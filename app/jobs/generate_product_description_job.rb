class GenerateProductDescriptionJob < ApplicationJob
  queue_as :default

  def perform(product_id)
    product = Product.find_by(id: product_id)
    return unless product
    return if product.description.present? 

    prompt = <<~PROMPT
      Generate a short product description (2-3 sentences) for:
      Name: #{product.name}
      Price: #{product.price}
      Return only the description text, no extra formatting.
    PROMPT

    description = AiService.ask(prompt)
    product.update(description: description) if description.present?
  end
end
