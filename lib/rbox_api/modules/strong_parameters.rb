# frozen_string_literal: true

module RboxAPI
  module Modules
    module StrongParameters
      extend ActiveSupport::Concern

      module Helpers
        extend ActiveSupport::Concern

        GRAPE_DATA_TYPES = [
          Grape::Validations::Types::PRIMITIVES.map(&:to_s),
          Grape::Validations::Types::STRUCTURES.map(&:to_s),
          'Boolean', 'JSON', 'File'
        ].flatten.freeze

        included do
          def define_param(attribute_name, required: false, field_type: nil, default_value: nil)
            return unless GRAPE_DATA_TYPES.include?(field_type)

            if required
              requires attribute_name, type: field_type.to_s.classify.safe_constantize, default: default_value
            else
              optional attribute_name, type: field_type.to_s.classify.safe_constantize, default: default_value
            end
          end

          def declared_attributes(config)
            model_class(config)
            return config[:attributes] unless defined?(model_class::RBOX_EXTRA_PARAMS)

            # If defined in model, make it an array of objects
            # Example:
            # [
            #   { column_name: :id, data_type: :integer, required: true },
            #   { column_name: :remark, data_type: :string, required: false },
            #   { column_name: :is_active, data_type: :boolean, required: false }
            # ]

            [config[:attributes], model_class::RBOX_EXTRA_PARAMS].flatten.compact.uniq
          end

          def model_class(config = {})
            @model_class ||= config.try(:dig, :model_name).to_s.safe_constantize
          end

          def rbox_api_config
            Rails.application.config.rbox_api_config[:paths]
          end
        end
      end

      if Grape::Validations::ParamsScope.included_modules.exclude?(Helpers)
        Grape::Validations::ParamsScope.class_eval { include Helpers }
      end

      class_methods do
        def strong_param(model, action_name = :create)
          params do
            requires :identifier, type: String if action_name.to_sym.eql?(:update) # Use identifier instead of id

            config       = rbox_api_config[model.to_s] || {}
            attrs_config = declared_attributes(config).presence || []
            attrs_config.each do |attr_config|
              attribute_name = attr_config[:column_name]
              if attr_config[:data_type].blank?
                model_attributes = model_class.attribute_types || {}
                attr_config[:data_type] = model_attributes[attribute_name].class.to_s.split('::')[-1]
              end

              define_param(attribute_name, required: attr_config[:required], field_type: attr_config[:data_type])
            end
          end
        end

        def pagination_params(default_options = {})
          params do
            define_param('page', required: false, field_type: 'Integer', default_value: default_options[:page])
            define_param('per_page', required: false, field_type: 'Integer', default_value: default_options[:per_page])
          end
        end
      end
    end
  end
end
