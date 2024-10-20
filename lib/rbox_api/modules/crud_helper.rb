# frozen_string_literal: true

module RboxAPI
  module Modules
    module CrudHelper
      def find_resource(identifier)
        identifier_query = { model_info[:identifier] => identifier }
        model_class.find_by(identifier_query) || raise(RboxAPI::Errors, 'Resource not found')
      end

      def resources_collection(search_params, search_advanced_params)
        RboxAPI::Modules::Search.new(model_info, search_params, search_advanced_params).call
      end

      def paginate_resources(resources, pagination_strategy, page, per_page)
        pagination_module = "Pagination::#{pagination_strategy.camelcase}".constantize
        pagination_module.paginate(resources, page, per_page)
      end

      def resource_representer
        "::Api::Representers::#{model_info[:representer]}".safe_constantize || RboxAPI::Representers::Resource
      end

      private

      def model_info(model_name = '')
        @model_info ||= model_config(model_name)
      end

      def model_class
        @model_class ||= model_info[:class].constantize
      end

      def model_config(route_name)
        model_config = config_model(route_name).dup
        raise(RboxAPI::Errors, 'Model not found') unless model_config[:model_name].to_s.safe_constantize.present?

        model_config.merge(class: model_config[:model_name].classify, pagination: config_pagination)
      end

      def rbox_api_config
        @rbox_api_config ||= Rails.application.config.rbox_api_config
      end

      def config_model(route_name)
        @config_model ||= rbox_api_config[:paths][route_name] || {}
      end

      def config_pagination
        @config_pagination ||= rbox_api_config[:pagination_type]
      end
    end
  end
end
