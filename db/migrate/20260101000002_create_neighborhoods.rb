class CreateNeighborhoods < ActiveRecord::Migration[7.1]
  def change
    create_table :neighborhoods do |t|
      t.string :name, null: false
      t.string :city, null: false
      t.string :state, null: false
      t.decimal :avg_price_per_sqm, precision: 10, scale: 2
      t.timestamps
    end

    add_index :neighborhoods, [:city, :name], unique: true
  end
end
