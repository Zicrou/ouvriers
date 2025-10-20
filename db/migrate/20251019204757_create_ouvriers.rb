class CreateOuvriers < ActiveRecord::Migration[8.0]
  def change
    create_table :ouvriers do |t|
      t.string :nom, null: false
      t.string :prenom, null: false
      t.string "telephone"
      t.bigint "domaine_id"
      t.bigint "metier_id"
      t.bigint "departement_id"
      t.string "adresse"
      t.bigint "region_id"
      t.string "telephone2"
      t.string "photo"
      t.string "photocni"
      t.string "numerocni"
      t.bigint "user_id"
      t.index ["departement_id"], name: "index_ouvriers_on_departement_id"
      t.index ["domaine_id"], name: "index_ouvriers_on_domaine_id"
      t.index ["metier_id"], name: "index_ouvriers_on_metier_id"
      t.index ["region_id"], name: "index_ouvriers_on_region_id"
      t.index ["user_id"], name: "index_ouvriers_on_user_id"
      t.timestamps
    end
  end
end
