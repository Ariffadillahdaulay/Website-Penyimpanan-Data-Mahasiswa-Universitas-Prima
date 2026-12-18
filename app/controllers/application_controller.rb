class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound do
    render json: { errors: ["Data tidak ditemukan"] }, status: :not_found
  end

  rescue_from ActionController::ParameterMissing do |e|
    render json: { errors: ["Parameter wajib diisi: #{e.param}"] }, status: :bad_request
  end
end
