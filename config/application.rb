require_relative "boot"
require "rails"
require "active_record/railtie"
require "action_controller/railtie"
Bundler.require(*Rails.groups)

module DataMahasiswa
  class Application < Rails::Application
    config.load_defaults 8.1
    config.api_only = true
    config.eager_load = Rails.env.production?
    config.public_file_server.enabled = true
    config.logger = ActiveSupport::Logger.new($stdout)
  end
end
