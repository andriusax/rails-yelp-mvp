Restaurant.destroy_all

# CATEGORIES = %w[Italian Japanese Chinese Mexican French Indian American Cafe Dessert]

5.times do
  Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    phone_number: Faker::PhoneNumber.phone_number,
    category: Restaurant::CATEGORIES.sample
  )
end
