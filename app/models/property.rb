class Property < ApplicationRecord
  belongs_to :owner
  belongs_to :neighborhood
  has_many :property_photos, -> { order(position: :asc) }, dependent: :destroy
  has_many :property_features, dependent: :destroy

  validates :title, :price, presence: true

  scope :available, -> { where(status: "available") }
  scope :by_status, ->(s) { where(status: s) if s.present? }
  scope :by_min_price, ->(p) { where("price >= ?", p) if p.present? }
  scope :by_max_price, ->(p) { where("price <= ?", p) if p.present? }
  scope :by_bedrooms, ->(n) { where(bedrooms: n) if n.present? }

  invalidates_namespace "properties"
  invalidates_namespace "properties", scope_name: "entity", scope_id: :id
  invalidates_namespace "neighborhoods", scope_id: ->(p) { p.neighborhood_id }
  # invalidates_polymorphic_parent :some_association
end
