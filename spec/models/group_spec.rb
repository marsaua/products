require 'rails_helper'

RSpec.describe Group, type: :model do
  let(:group) { create(:group) }

  describe 'validations' do
    it 'is invalid without name' do
      group = build(:group, name: nil)
      expect(group).not_to be_valid
    end

    it 'is invalid with short name' do
      group = build(:group, name: 'T')
      expect(group).not_to be_valid
    end

    it 'is invalid with the same name' do
      create(:group, name: "Abrakadabra")
      group = build(:group, name: "Abrakadabra")
      expect(group).not_to be_valid
    end
  end
end
