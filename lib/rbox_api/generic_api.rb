# frozen_string_literal: true

module RboxAPI
  class GenericAPI < Grape::API
    include ::RboxAPI::Modules::StrongParameters

    class_attribute :config
    class_attribute :mine
    class_attribute :path_model_name
    class_attribute :path_model_config
    self.config = Rails.application.config
    self.mine   = self

    prefix config.rbox_api_prefix
    format :json

    config.rbox_api_versions.each do |api_version|
      version api_version, using: :path

      config.rbox_api_config[:paths].keys.each do |path_name|
        mine.path_model_config = config.rbox_api_config[:paths][path_name]
        mine.path_model_name = path_name
        include ::RboxAPI::Modules::Crud
      end

      add_swagger_documentation info: { title: 'CRUD API' }
    end
  end
end
