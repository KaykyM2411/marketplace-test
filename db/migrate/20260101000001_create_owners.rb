class CreateOwners < ActiveRecord::Migration[7.1]
  def change
    create_table :owners do |t|
      t.string :name, null: false
      t.string :email
      t.string :phone
      t.string :avatar_url
      t.timestamps
    end
  end
end
