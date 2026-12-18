class Api::MahasiswasController < ApplicationController
  before_action :set_mahasiswa, only: [:show, :update, :destroy]

  # GET /api/mahasiswas?q=kata
  def index
    data = Mahasiswa.order(:nim)
    if params[:q].present?
      kata = "%#{Mahasiswa.sanitize_sql_like(params[:q].strip.downcase)}%"
      data = data.where("LOWER(nim) LIKE :k OR LOWER(nama) LIKE :k OR LOWER(prodi) LIKE :k", k: kata)
    end
    render json: data
  end

  # GET /api/mahasiswas/:id
  def show
    render json: @mahasiswa
  end

  # POST /api/mahasiswas
  def create
    mahasiswa = Mahasiswa.new(mahasiswa_params)
    if mahasiswa.save
      render json: mahasiswa, status: :created
    else
      render json: { errors: mahasiswa.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT/PATCH /api/mahasiswas/:id
  def update
    if @mahasiswa.update(mahasiswa_params)
      render json: @mahasiswa
    else
      render json: { errors: @mahasiswa.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/mahasiswas/:id
  def destroy
    if @mahasiswa.destroy
      head :no_content
    else
      render json: { errors: @mahasiswa.errors.full_messages }, status: :conflict
    end
  end

  private

  def set_mahasiswa
    @mahasiswa = Mahasiswa.find(params[:id])
  end

  def mahasiswa_params
    params.require(:mahasiswa).permit(:nim, :nama, :prodi, :angkatan)
  end
end
