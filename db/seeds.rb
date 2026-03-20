require 'csv'

# Clear old data
PlantTag.destroy_all
CareGuide.destroy_all
Plant.destroy_all
Category.destroy_all
Tag.destroy_all

# 🌿 Categories
indoor = Category.create!(name: "Indoor", description: "Indoor plants")
outdoor = Category.create!(name: "Outdoor", description: "Outdoor plants")
succulent = Category.create!(name: "Succulent", description: "Low water plants")

categories = [ indoor, outdoor, succulent ]

# 🏷 Tags
easy = Tag.create!(name: "Easy Care")
air = Tag.create!(name: "Air Purifying")
pet = Tag.create!(name: "Pet Friendly")

tags = [ easy, air, pet ]

# =========================================================
# 🌸 SOURCE 1: MANUAL REAL PLANTS
# =========================================================
manual_plants = [
  { name: "Rose", sci: "Rosa", category: outdoor },
  { name: "Tulip", sci: "Tulipa", category: outdoor },
  { name: "Aloe Vera", sci: "Aloe barbadensis", category: succulent },
  { name: "Snake Plant", sci: "Sansevieria", category: indoor },
  { name: "Money Plant", sci: "Epipremnum aureum", category: indoor },
  { name: "Lavender", sci: "Lavandula", category: outdoor }
]

manual_plants.each do |p|
  plant = Plant.create!(
    name: p[:name],
    scientific_name: p[:sci],
    image_url: "https://picsum.photos/300/300?random=#{rand(1000)}",
    description: "#{p[:name]} is a popular plant.",
    sunlight: "Medium",
    water: "Weekly",
    category: p[:category]
  )

  CareGuide.create!(
    watering: "Moderate watering",
    sunlight: "Medium sunlight",
    soil: "Well-drained soil",
    temperature: "20-25°C",
    plant: plant
  )

  plant.tags << tags.sample(2)
end

# =========================================================
# 🌱 SOURCE 2: FAKER DATA (50 plants per category)
# =========================================================
plant_names = [ "Rose", "Tulip", "Lily", "Cactus", "Fern", "Palm", "Bamboo", "Orchid" ]

categories.each do |category|
  70.times do
    plant = Plant.create!(
      name: plant_names.sample,
      scientific_name: Faker::Lorem.word.capitalize,
      image_url: "https://picsum.photos/300/300?random=#{rand(10_000)}",
      description: Faker::Lorem.sentence,
      sunlight: [ "Low", "Medium", "High" ].sample,
      water: [ "Daily", "Weekly", "Low" ].sample,
      category: category
    )

    CareGuide.create!(
      watering: [ "Water daily", "Water weekly", "Low water" ].sample,
      sunlight: [ "Full sun", "Partial shade", "Low light" ].sample,
      soil: "Well-drained soil",
      temperature: "#{rand(15..30)}°C",
      plant: plant
    )

    plant.tags << tags.sample(2)
  end
end

# =========================================================
# 🌼 SOURCE 3: CSV DATA
# =========================================================
CSV.foreach(Rails.root.join('db/plants.csv'), headers: true) do |row|
  category = Category.find_by(name: row['category'])

  next unless category

  plant = Plant.create!(
    name: row['name'],
    scientific_name: row['scientific_name'],
    image_url: "https://picsum.photos/300/300?random=#{rand(5000)}",
    description: "Imported from CSV",
    sunlight: "Medium",
    water: "Weekly",
    category: category
  )

  CareGuide.create!(
    watering: "Moderate",
    sunlight: "Medium",
    soil: "Well-drained",
    temperature: "20°C",
    plant: plant
  )

  plant.tags << tags.sample(2)
end

puts "✅ Seeding complete!"
puts "Plants count: #{Plant.count}"
puts "Care guides count: #{CareGuide.count}"
