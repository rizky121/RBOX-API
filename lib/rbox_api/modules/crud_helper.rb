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
        return resources if pagination_strategy.blank?

        pagination_module = "Pagination::#{pagination_strategy.camelcase}".constantize
        pagination_module.paginate(resources, page, per_page)
      end

      def resource_representer
        model_info[:representer].to_s.safe_constantize || RboxAPI::Representers::Resource
      end

      def permitted_params
        # TODO:
        # Configure params dynamically, if there is a required params not available, or didn't match with data type, raise an error params
        excluded_params = %w[identifier]
        declared(params, include_missing: false).to_h.except(*excluded_params)
      end

      private

      ### END: Strong Parameters Config
      ### START: Default Config

      def request_model_path
        model_path = rbox_api_config[:paths].keys.select { |path_name| request.url.include?(path_name) }[0]
        model_path || request.path.gsub("/api/#{version}/", '')
      end

      def model_info(model_name = '')
        @model_info ||= model_config(model_name)
      end

      def model_class
        @model_class ||= model_info[:class].safe_constantize
      end

      def model_config(route_name)
        model_config = config_model(route_name).dup
        return {} if whitelist_route_names.include?(route_name)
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

      def config_model_pagination
        model_config(route_name)
      end

      def whitelist_route_names
        %w[swagger_doc]
      end

      ### END: Default Config
    end
  end
end
