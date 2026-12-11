class Api::MahasiswasController < ApplicationController
  def index
    render json: Mahasiswa.order(:nim)
  end

  def create
    mahasiswa = Mahasiswa.new(params.require(:mahasiswa).permit(:nim, :nama, :prodi, :angkatan))
    if mahasiswa.save
      render json: mahasiswa, status: :created
    else
      render json: { errors: mahasiswa.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    Mahasiswa.find(params[:id]).destroy!
    head :no_content
  end
end
