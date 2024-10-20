# frozen_string_literal: true

module RboxAPI
  module Modules
    module CrudHelper
      def model_config(route_name)
        config     = Rails.application.config.rbox_api_config[:paths][route_name] || {}
        model_name = config[:model_name]
        raise(RboxAPI::Errors, 'Model not found') unless model_name.to_s.safe_constantize.present?

        config.merge(class: model_name.classify)
      end

      def paginate_resources(resources, pagination_strategy, page, per_page)
        pagination_module = "Pagination::#{pagination_strategy.camelcase}".constantize
        pagination_module.paginate(resources, page, per_page)
      end

      def resources_collection(search_params, search_advanced_params)
        RboxAPI::Modules::Search.new(model_info, search_params, search_advanced_params).call
      end

      def resource_representer
        "::Api::Representers::#{model_info[:representer]}".safe_constantize || RboxAPI::Representers::Resource
      end

      def find_resource(identifier)
        identifier_query = { model_info[:identifier] => identifier }
        model_class.find_by(identifier_query) || raise(RboxAPI::Errors, 'Resource not found')
      end

      def model_info(model_name = '')
        @model_info ||= model_config(model_name)
      end

      def model_class
        @model_class ||= model_info[:class].constantize
      end
    end
  end
end
