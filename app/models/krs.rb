class Krs < ApplicationRecord
  self.table_name = "krs"
  belongs_to :mahasiswa
  belongs_to :mata_kuliah
  validates :tahun_ajaran, :semester, presence: true
  validates :semester, inclusion: { in: %w[ganjil genap] }
end
