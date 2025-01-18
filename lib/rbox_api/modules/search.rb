# frozen_string_literal: true

module RboxAPI
  module Modules
    class Search
      attr_accessor :model, :model_info, :model_name, :search, :search_advanced

      def initialize(model_info, search_params, search_advanced_params = {})
        @model_info      = model_info
        @model_name      = model_info[:model_name]
        @model           = model_info[:class].to_s.safe_constantize
        @search          = search_params.presence || ''
        @search_advanced = search_advanced_params.presence || {}
      end

      def call
        return search_by_service if search_service.present?

        search_by_model
      end

      private

      def search_by_service
        search_service.new(search, search_advanced).call
      end

      def search_by_model
        # model.generic_search(search).ransack(search_advanced).result
        return [] if model.blank?

        model.ransack(search_advanced).result
      end

      def search_service
        return @search_service if @search_service.present?

        @search_service   = model_info[:search_service].to_s.safe_constantize
        @search_service ||= "::Api::Searches::#{model_name}".safe_constantize
      end
    end
  end
end
