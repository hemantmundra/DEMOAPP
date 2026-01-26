class CreateClothingItems < ActiveRecord::Migration[8.1]
  def change
    create_table :clothing_items do |t|
      t.string :name, null: false
      t.string :category, null: false
      t.string :color, null: false
      t.string :brand
      t.date :purchase_date, null: false
      t.text :tags, array: true, default: []

      t.timestamps
    end

    add_index :clothing_items, :category
    add_index :clothing_items, :color
    add_index :clothing_items, :tags, using: :gin
    add_index :clothing_items, :purchase_date
  end
end
