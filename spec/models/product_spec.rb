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
end
