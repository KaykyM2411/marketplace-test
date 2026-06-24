class CreatePropertyPhotos < ActiveRecord::Migration[7.1]
  def change
    create_table :property_photos do |t|
      t.references :property, null: false, foreign_key: true
      t.string :url, null: false
      t.string :caption
      t.integer :position, default: 0
      t.timestamps
    end

    add_index :property_photos, [:property_id, :position]
  end
end
