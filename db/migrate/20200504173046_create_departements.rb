class CreateDepartements < ActiveRecord::Migration[5.2]
  def change
    create_table :departements do |t|
      t.string :name, unique: true
      t.references :region, foreign_key: true

      t.timestamps
    end
  end
end
