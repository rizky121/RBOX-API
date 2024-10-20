# frozen_string_literal: true

require 'rails/generators'

module RboxApi
  class InstallGenerator < Rails::Generators::Base
    source_root File.expand_path('templates/installation', __dir__)

    desc 'Installs RboxApi'

    def copy_config_yml
      template 'rbox_api.yml', 'config/rbox_api.yml'
    end

    def copy_initializer
      template 'rbox_api.rb', 'config/initializers/rbox_api.rb'
    end
  end
end
