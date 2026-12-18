class Mahasiswa < ApplicationRecord
  has_many :krs, class_name: "Krs", dependent: :restrict_with_error

  normalizes :nim, :nama, :prodi, with: ->(v) { v.strip }

  validates :nim, :nama, :prodi, :angkatan, presence: true
  validates :nim, uniqueness: true,
                  format: { with: /\A\d{5,15}\z/, message: "harus berupa angka 5 sampai 15 digit" },
                  allow_blank: true
  validates :nama, length: { maximum: 100 }
  validates :angkatan, numericality: { only_integer: true,
                                       greater_than_or_equal_to: 2000,
                                       less_than_or_equal_to: ->(_) { Date.current.year + 1 } },
                       allow_blank: true
end
