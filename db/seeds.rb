# Clear existing data
ClothingItem.destroy_all

puts "Creating clothing items..."

clothing_items = [
  {
    name: "Classic White Oxford Shirt",
    category: "tops",
    color: "white",
    brand: "Ralph Lauren",
    purchase_date: Date.new(2025, 3, 15),
    tags: ["formal", "work", "classic"]
  },
  {
    name: "Slim Fit Dark Jeans",
    category: "bottoms",
    color: "navy",
    brand: "Levi's",
    purchase_date: Date.new(2024, 11, 20),
    tags: ["casual", "everyday", "favorite"]
  },
  {
    name: "Black Wool Peacoat",
    category: "outerwear",
    color: "black",
    brand: "J.Crew",
    purchase_date: Date.new(2023, 10, 5),
    tags: ["winter", "formal", "warm"]
  },
  {
    name: "Vintage Band T-Shirt",
    category: "tops",
    color: "gray",
    brand: nil,
    purchase_date: Date.new(2024, 7, 12),
    tags: ["casual", "vintage", "summer"]
  },
  {
    name: "Running Sneakers",
    category: "shoes",
    color: "white",
    brand: "Nike",
    purchase_date: Date.new(2025, 1, 8),
    tags: ["athletic", "comfortable", "everyday"]
  },
  {
    name: "Floral Summer Dress",
    category: "dresses",
    color: "pink",
    brand: "Zara",
    purchase_date: Date.new(2024, 5, 30),
    tags: ["summer", "casual", "floral"]
  },
  {
    name: "Khaki Chinos",
    category: "bottoms",
    color: "khaki",
    brand: "Dockers",
    purchase_date: Date.new(2024, 9, 18),
    tags: ["work", "casual", "versatile"]
  },
  {
    name: "Leather Belt",
    category: "accessories",
    color: "brown",
    brand: "Coach",
    purchase_date: Date.new(2023, 12, 25),
    tags: ["formal", "classic", "gift"]
  },
  {
    name: "Yoga Pants",
    category: "activewear",
    color: "black",
    brand: "Lululemon",
    purchase_date: Date.new(2025, 2, 14),
    tags: ["athletic", "comfortable", "everyday"]
  },
  {
    name: "Navy Blue Blazer",
    category: "formal",
    color: "navy",
    brand: "Hugo Boss",
    purchase_date: Date.new(2024, 4, 1),
    tags: ["formal", "work", "interview"]
  },
  {
    name: "Striped Beach Towel Wrap",
    category: "swimwear",
    color: "blue",
    brand: nil,
    purchase_date: Date.new(2024, 6, 15),
    tags: ["summer", "beach", "vacation"]
  },
  {
    name: "Cozy Fleece Pajamas",
    category: "sleepwear",
    color: "gray",
    brand: "Uniqlo",
    purchase_date: Date.new(2024, 12, 10),
    tags: ["comfortable", "winter", "cozy"]
  }
]

clothing_items.each do |item_attrs|
  ClothingItem.create!(item_attrs)
  puts "  Created: #{item_attrs[:name]}"
end

puts "\nDone! Created #{ClothingItem.count} clothing items."
