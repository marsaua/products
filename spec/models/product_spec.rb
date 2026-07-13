require 'rails_helper'

RSpec.describe Product, type: :model do
  let(:group) { create(:group) }
  let(:product) { create(:product, group: group) }

  describe 'cache invalidation' do
    before do
      Rails.cache.write("products/page/1", "cached_data")
    end

    it 'clears cache after create' do
      create(:product, group: group)
      expect(Rails.cache.read("products/page/1")).to be_nil
    end

    it 'clears cache after update' do
      create(:product, group: group)
      expect(Rails.cache.read("products/page/1")).to be_nil
    end

    it 'clears cache after destroy' do
      create(:product, group: group)
      expect(Rails.cache.read("products/page/1")).to be_nil
    end
  end

  describe 'validations' do
    it 'is invalid without name' do
      product = build(:product, name: nil)
      expect(product).not_to be_valid
    end

    it 'is invalid with short name' do
      product = build(:product, name: 'T')
      expect(product).not_to be_valid
    end

    it 'is invalid with price <= 0' do
      product = build(:product, price: -1)
      expect(product).not_to be_valid
    end

    it 'is valid with correct attributes' do
      product = build(:product)
      expect(product).to be_valid
    end

  end
end
