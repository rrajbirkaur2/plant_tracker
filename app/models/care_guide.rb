class CareGuide < ApplicationRecord
  belongs_to :plant

  validates :watering, presence: true
end
