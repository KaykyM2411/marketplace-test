# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_01_01_000006) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "neighborhoods", force: :cascade do |t|
    t.string "name", null: false
    t.string "city", null: false
    t.string "state", null: false
    t.decimal "avg_price_per_sqm", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city", "name"], name: "index_neighborhoods_on_city_and_name", unique: true
  end

  create_table "owners", force: :cascade do |t|
    t.string "name", null: false
    t.string "email"
    t.string "phone"
    t.string "avatar_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "properties", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.decimal "price", precision: 12, scale: 2, null: false
    t.string "status", default: "available"
    t.integer "bedrooms"
    t.integer "bathrooms"
    t.integer "area"
    t.string "address"
    t.decimal "latitude", precision: 10, scale: 6
    t.decimal "longitude", precision: 10, scale: 6
    t.bigint "owner_id", null: false
    t.bigint "neighborhood_id", null: false
    t.integer "tenant_id", default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood_id"], name: "index_properties_on_neighborhood_id"
    t.index ["owner_id"], name: "index_properties_on_owner_id"
    t.index ["status", "tenant_id"], name: "index_properties_on_status_and_tenant_id"
    t.index ["status"], name: "index_properties_on_status"
    t.index ["tenant_id"], name: "index_properties_on_tenant_id"
  end

  create_table "property_features", force: :cascade do |t|
    t.bigint "property_id", null: false
    t.string "name", null: false
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["property_id", "name"], name: "index_property_features_on_property_id_and_name", unique: true
    t.index ["property_id"], name: "index_property_features_on_property_id"
  end

  create_table "property_photos", force: :cascade do |t|
    t.bigint "property_id", null: false
    t.string "url", null: false
    t.string "caption"
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["property_id", "position"], name: "index_property_photos_on_property_id_and_position"
    t.index ["property_id"], name: "index_property_photos_on_property_id"
  end

  add_foreign_key "properties", "neighborhoods"
  add_foreign_key "properties", "owners"
  add_foreign_key "property_features", "properties"
  add_foreign_key "property_photos", "properties"
end
