require 'rails_helper'

RSpec.describe GenerateRelatedProductsJob, type: :job do
  let(:group) { create(:group) }
  let(:product) { create(:product, group: group) }
  let(:other_product) { create(:product, group: group) }

  it 'creates related products' do
    allow(AiService).to receive(:ask).and_return("[#{other_product.id}]")

    expect { GenerateRelatedProductsJob.perform_now(product.id) }
      .to change { RelatedProduct.where(product_id: product.id).count }
      .from(0).to(1)
  end

  it 'replaces existing related products on re-run' do
    allow(AiService).to receive(:ask).and_return("[#{other_product.id}]")
    GenerateRelatedProductsJob.perform_now(product.id)

    another_product = create(:product, group: group)
    allow(AiService).to receive(:ask).and_return("[#{another_product.id}]")
    GenerateRelatedProductsJob.perform_now(product.id)

    expect(RelatedProduct.where(product_id: product.id).count).to eq(1)
    expect(RelatedProduct.find_by(product_id: product.id).related_product_id).to eq(another_product.id)
  end
end
