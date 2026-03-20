class Plant < ApplicationRecord
  belongs_to :category
  has_one :care_guide, dependent: :destroy
  has_many :plant_tags, dependent: :destroy
  has_many :tags, through: :plant_tags

  validates :name, presence: true
  validates :scientific_name, presence: true
end
