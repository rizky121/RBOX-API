# frozen_string_literal: true

module RboxAPI
  module Modules
    module Crud
      def self.included(base)
        base.class_eval do
          helpers CrudHelper

          before do
            model_info(params[:model])
          end

          desc 'Create a new resource'
          params do
            requires :model, type: String
            requires :attributes, type: Hash
          end
          post ':model' do
            resource = model_class.create(params[:attributes])
            present resource, with: resource_representer
          end

          desc 'Get all resources with pagination'
          params do
            requires :model, type: String
            optional :page, type: Integer, default: 1
            optional :per_page, type: Integer, default: 10
          end
          get ':model' do
            collection = resources_collection(params[:search], params[:search_advanced])
            resources  = paginate_resources(collection, model_info[:pagination], params[:page], params[:per_page])
            present resources, with: resource_representer
          end

          desc 'Get a single resource'
          params do
            requires :model, type: String
            requires :identifier, type: String  # Use identifier instead of id
          end
          get ':model/:identifier' do
            resource = find_resource(params[:identifier])
            present resource, with: resource_representer
          end

          desc 'Update a resource'
          params do
            requires :model, type: String
            requires :identifier, type: String  # Use identifier instead of id
            optional :attributes, type: Hash
          end
          put ':model/:identifier' do
            resource = find_resource(params[:identifier])
            resource.update(params[:attributes])
            present resource, with: resource_representer
          end

          desc 'Delete a resource'
          params do
            requires :model, type: String
            requires :identifier, type: String  # Use identifier instead of id
          end
          delete ':model/:identifier' do
            resource = find_resource(params[:identifier])
            resource.destroy
            present resource, with: resource_representer
          end

          add_swagger_documentation info: { title: 'CRUD API' }
        end
      end
    end
  end
end
