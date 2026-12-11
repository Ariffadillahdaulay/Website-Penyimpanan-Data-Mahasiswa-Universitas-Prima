class AddKrsDomain < ActiveRecord::Migration[8.1]
  def change
    create_table :mata_kuliahs do |t|
      t.string  :kode,  null: false
      t.string  :nama,  null: false
      t.integer :sks,   null: false
      t.integer :kuota, null: false
      t.timestamps

      t.index :kode, unique: true
      t.check_constraint "sks BETWEEN 1 AND 6", name: "chk_mata_kuliahs_sks"
      t.check_constraint "kuota > 0", name: "chk_mata_kuliahs_kuota"
    end

    create_table :krs do |t|
      t.references :mahasiswa, null: false, index: false,
                   foreign_key: { on_delete: :restrict }
      t.references :mata_kuliah, null: false, index: false,
                   foreign_key: { on_delete: :restrict }
      t.string :tahun_ajaran, null: false
      t.string :semester,     null: false
      t.timestamps

      # Satu mahasiswa tidak boleh mengambil mata kuliah yang sama dua kali per periode
      t.index [:mahasiswa_id, :mata_kuliah_id, :tahun_ajaran, :semester],
              unique: true, name: "uniq_krs_per_periode"
      # Untuk daftar peserta dan hitung kuota
      t.index [:mata_kuliah_id, :tahun_ajaran, :semester],
              name: "idx_krs_peserta"
      t.check_constraint "semester IN ('ganjil', 'genap')", name: "chk_krs_semester"
    end
  end
end
