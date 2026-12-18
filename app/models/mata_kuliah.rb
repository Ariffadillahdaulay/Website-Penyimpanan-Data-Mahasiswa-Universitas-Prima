class MataKuliah < ApplicationRecord
  has_many :krs, class_name: "Krs", dependent: :restrict_with_error
  validates :kode, :nama, :sks, :kuota, presence: true
  validates :kode, uniqueness: true
end
