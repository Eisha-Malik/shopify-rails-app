class Product < ApplicationRecord
  validates :shopify_id, presence: true, uniqueness: true
  validates :title, presence: true
end
