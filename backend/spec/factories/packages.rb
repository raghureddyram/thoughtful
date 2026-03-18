FactoryBot.define do
  factory :package do
    width { 50 }
    height { 50 }
    length { 50 }
    mass { 5 }

    trait :bulky_by_volume do
      width { 200 }
      height { 100 }
      length { 100 }
    end

    trait :bulky_by_dimension do
      width { 150 }
      height { 10 }
      length { 10 }
    end

    trait :heavy do
      mass { 20 }
    end
  end
end
