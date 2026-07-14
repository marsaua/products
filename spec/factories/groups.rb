FactoryBot.define do
  factory :group do
    name { Faker::Commerce.unique.department }
  end
end
