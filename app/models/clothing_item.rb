class ClothingItem < ApplicationRecord
  # Multiple image attachments
  has_many_attached :images

  # Callbacks
  before_validation :normalize_tags

  # Validations
  validates :name, presence: true
  validates :category, presence: true
  validates :color, presence: true
  validates :purchase_date, presence: true
  validate :acceptable_images

  # Scopes for filtering
  scope :search, ->(query) {
    return all if query.blank?
    search_term = "%#{query.downcase}%"
    where("LOWER(name) LIKE :q OR LOWER(brand) LIKE :q OR EXISTS (SELECT 1 FROM unnest(tags) AS tag WHERE LOWER(tag) LIKE :q)", q: search_term)
  }

  scope :by_category, ->(category) {
    return all if category.blank?
    where(category: category)
  }

  scope :by_color, ->(color) {
    return all if color.blank?
    where(color: color)
  }

  scope :with_tags, ->(tags) {
    return all if tags.blank?
    tags = Array(tags).reject(&:blank?)
    return all if tags.empty?
    where("tags @> ARRAY[?]::text[]", tags)
  }

  scope :sorted_by, ->(sort_option) {
    case sort_option
    when "purchase_date_asc"
      order(purchase_date: :asc)
    else
      order(purchase_date: :desc)
    end
  }

  # Class methods for filter dropdowns
  def self.distinct_categories
    distinct.pluck(:category).compact.sort
  end

  def self.distinct_colors
    distinct.pluck(:color).compact.sort
  end

  def self.all_tags
    pluck(:tags).flatten.uniq.sort
  end

  # Helper to get the first/cover image
  def cover_image
    images.first
  end

  # Helper for form: convert tags array to comma-separated string
  def tags_string
    tags.join(", ")
  end

  # Helper for form: set tags from comma-separated string
  def tags_string=(value)
    self.tags = value.to_s.split(",").map(&:strip)
  end

  private

  def normalize_tags
    return if tags.nil?
    self.tags = tags
      .map { |tag| tag.to_s.strip.downcase }
      .reject(&:blank?)
      .uniq
  end

  def acceptable_images
    return unless images.attached?

    images.each do |image|
      unless image.blob.byte_size <= 5.megabytes
        errors.add(:images, "each image must be less than 5MB")
        break
      end

      acceptable_types = ["image/jpeg", "image/png", "image/gif", "image/webp"]
      unless acceptable_types.include?(image.content_type)
        errors.add(:images, "must be JPEG, PNG, GIF, or WebP")
        break
      end
    end
  end
end
