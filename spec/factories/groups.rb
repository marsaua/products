FactoryBot.define do
    factory :group do
      name { Faker::Commerce.department }
    end
  end
