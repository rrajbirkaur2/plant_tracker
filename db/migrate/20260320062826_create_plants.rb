class CreatePlants < ActiveRecord::Migration[7.2]
  def change
    create_table :plants do |t|
      t.string :name
      t.string :scientific_name
      t.string :image_url
      t.text :description
      t.string :sunlight
      t.string :water
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
