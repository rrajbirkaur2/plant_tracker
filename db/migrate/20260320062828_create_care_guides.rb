class CreateCareGuides < ActiveRecord::Migration[7.2]
  def change
    create_table :care_guides do |t|
      t.text :watering
      t.text :sunlight
      t.string :soil
      t.string :temperature
      t.references :plant, null: false, foreign_key: true

      t.timestamps
    end
  end
end
