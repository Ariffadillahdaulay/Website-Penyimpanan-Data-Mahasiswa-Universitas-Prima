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

ActiveRecord::Schema[8.1].define(version: 2026_12_12_000000) do
  create_table "krs", force: :cascade do |t|
    t.integer "mahasiswa_id", null: false
    t.integer "mata_kuliah_id", null: false
    t.string "tahun_ajaran", null: false
    t.string "semester", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["mahasiswa_id", "mata_kuliah_id", "tahun_ajaran", "semester"], name: "uniq_krs_per_periode", unique: true
    t.index ["mata_kuliah_id", "tahun_ajaran", "semester"], name: "idx_krs_peserta"
    t.check_constraint "semester IN ('ganjil', 'genap')", name: "chk_krs_semester"
  end

  create_table "mahasiswas", force: :cascade do |t|
    t.string "nim", null: false
    t.string "nama", null: false
    t.string "prodi", null: false
    t.integer "angkatan", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["nim"], name: "index_mahasiswas_on_nim", unique: true
  end

  create_table "mata_kuliahs", force: :cascade do |t|
    t.string "kode", null: false
    t.string "nama", null: false
    t.integer "sks", null: false
    t.integer "kuota", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["kode"], name: "index_mata_kuliahs_on_kode", unique: true
    t.check_constraint "kuota > 0", name: "chk_mata_kuliahs_kuota"
    t.check_constraint "sks BETWEEN 1 AND 6", name: "chk_mata_kuliahs_sks"
  end

  add_foreign_key "krs", "mahasiswas", on_delete: :restrict
  add_foreign_key "krs", "mata_kuliahs", on_delete: :restrict
end
