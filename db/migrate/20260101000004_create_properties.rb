class CreateProperties < ActiveRecord::Migration[7.1]
  def change
    create_table :properties do |t|
      t.string :title, null: false
      t.text :description
      t.decimal :price, precision: 12, scale: 2, null: false
      t.string :status, default: "available"
      t.integer :bedrooms
      t.integer :bathrooms
      t.integer :area
      t.string :address
      t.decimal :latitude, precision: 10, scale: 6
      t.decimal :longitude, precision: 10, scale: 6
      t.references :owner, null: false, foreign_key: true
      t.references :neighborhood, null: false, foreign_key: true
      t.integer :tenant_id, null: false, default: 1
      t.timestamps
    end

    add_index :properties, :status
    add_index :properties, :tenant_id
    add_index :properties, [:status, :tenant_id]
  end
end
