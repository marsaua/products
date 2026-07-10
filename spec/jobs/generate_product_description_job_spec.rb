require 'rails_helper'

RSpec.describe GenerateProductDescriptionJob, type: :job do
  let(:group) { create(:group) }

  context 'when product has no description' do
    let(:product) { create(:product, group: group, description: nil) }

    it 'generates a product description' do
      allow(AiService).to receive(:ask).and_return("This is a test description")

      expect { GenerateProductDescriptionJob.perform_now(product.id) }
        .to change { product.reload.description }
        .from(nil).to("This is a test description")
    end
  end

  context 'when product already has description' do
    let(:product) { create(:product, group: group, description: "Existing description") }

    it 'does not overwrite existing description' do
      expect(AiService).not_to receive(:ask)

      GenerateProductDescriptionJob.perform_now(product.id)
      expect(product.reload.description).to eq("Existing description")
    end
  end
end
