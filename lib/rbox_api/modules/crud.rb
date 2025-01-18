# frozen_string_literal: true

module RboxAPI
  module Modules
    module Crud
      def self.included(base)
        base.class_eval do
          include ::RboxAPI::Modules::StrongParameters::Helpers

          helpers CrudHelper

          before do
            model_info(request_model_path)
          end

          desc "Get all #{path_model_name} resources with pagination"
          pagination_params(path_model_config[:pagination_config] || {})
          get path_model_name do
            collection = resources_collection(params[:search], params[:search_advanced])
            resources  = paginate_resources(collection, model_info[:pagination], params[:page], params[:per_page])
            present resources, with: resource_representer
          end

          desc "Get a single resource #{path_model_name}"
          params do
          end
          get "#{path_model_name}/:identifier" do
            resource = find_resource(params[:identifier])
            present resource, with: resource_representer
          end

          desc "Create a new resource #{path_model_name}"
          strong_param(path_model_name)
          post path_model_name do
            resource = model_class.create(permitted_params)
            present resource, with: resource_representer
          end

          desc "Update a resource #{path_model_name}"
          strong_param(path_model_name, :update)
          put "#{path_model_name}/:identifier" do
            resource = find_resource(params[:identifier])
            resource.update(permitted_params)
            present resource, with: resource_representer
          end

          desc "Delete a resource #{path_model_name}"
          params do
          end
          delete "#{path_model_name}/:identifier" do
            resource = find_resource(params[:identifier])
            resource.destroy
            present resource, with: resource_representer
          end
        end
      end
    end
  end
end
