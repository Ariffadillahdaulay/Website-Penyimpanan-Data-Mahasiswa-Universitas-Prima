class CreateMahasiswas < ActiveRecord::Migration[8.1]
  def change
    create_table :mahasiswas do |t|
      t.string :nim, null: false, index: { unique: true }
      t.string :nama, null: false
      t.string :prodi, null: false
      t.integer :angkatan, null: false
      t.timestamps
    end
  end
end
