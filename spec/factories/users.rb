FactoryBot.define do
    factory :user do
      email { Faker::Internet.unique.email }
      password { "password123" }
      name { Faker::Name.name }
      role { :user }
  
      trait :admin do
        role { :admin }
      end
    end
  end