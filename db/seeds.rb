[
  ["2201001", "Budi Santoso",   "Teknik Informatika", 2022],
  ["2201002", "Siti Aisyah",    "Sistem Informasi",   2022],
  ["2301003", "Rizky Pratama",  "Teknik Informatika", 2023]
].each do |nim, nama, prodi, angkatan|
  Mahasiswa.find_or_create_by!(nim: nim) do |m|
    m.nama = nama
    m.prodi = prodi
    m.angkatan = angkatan
  end
end
