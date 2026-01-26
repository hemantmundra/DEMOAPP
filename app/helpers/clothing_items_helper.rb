module ClothingItemsHelper
  COLOR_MAP = {
    "black" => "#1f2937",
    "white" => "#f9fafb",
    "gray" => "#6b7280",
    "grey" => "#6b7280",
    "red" => "#dc2626",
    "blue" => "#2563eb",
    "navy" => "#1e3a8a",
    "green" => "#16a34a",
    "yellow" => "#eab308",
    "orange" => "#ea580c",
    "purple" => "#9333ea",
    "pink" => "#ec4899",
    "brown" => "#92400e",
    "beige" => "#d4c4a8",
    "cream" => "#fffdd0",
    "tan" => "#d2b48c",
    "khaki" => "#c3b091",
    "olive" => "#808000",
    "maroon" => "#800000",
    "teal" => "#0d9488",
    "coral" => "#ff7f50",
    "burgundy" => "#800020"
  }.freeze

  def color_code(color_name)
    COLOR_MAP[color_name.downcase] || "#9ca3af"
  end
end
