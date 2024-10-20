# frozen_string_literal: true

module RboxAPI
  class GenericAPI < Grape::API
    class_attribute :config
    self.config = Rails.application.config

    prefix config.rbox_api_prefix
    format :json

    config.rbox_api_versions.each do |api_version|
      version api_version, using: :path

      include ::RboxAPI::Modules::Crud
    end
  end
end
