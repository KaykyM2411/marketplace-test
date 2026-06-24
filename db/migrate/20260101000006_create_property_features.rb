class CreatePropertyFeatures < ActiveRecord::Migration[7.1]
  def change
    create_table :property_features do |t|
      t.references :property, null: false, foreign_key: true
      t.string :name, null: false
      t.string :value
      t.timestamps
    end

    add_index :property_features, [:property_id, :name], unique: true
  end
end
