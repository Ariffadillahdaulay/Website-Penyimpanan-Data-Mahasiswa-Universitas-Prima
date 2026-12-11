class Mahasiswa < ApplicationRecord
  validates :nim, :nama, :prodi, :angkatan, presence: true
  validates :nim, uniqueness: true
  validates :angkatan, numericality: { only_integer: true }, allow_blank: true
end
