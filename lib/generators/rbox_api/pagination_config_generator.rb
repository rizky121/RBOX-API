# frozen_string_literal: true

require 'rails/generators'

module RboxApi
  class PaginationConfigGenerator < Rails::Generators::Base
    PAGINATION_TYPES = {
      'kaminari' => { config_file: 'kaminari_config.rb' },
      'pagy' => { config_file: '' },
      'will_paginate' => { config_file: 'will_paginate.rb' }
    }.freeze

    source_root File.expand_path('templates/pagination', __dir__)
    argument :pagination_type, type: :string, default: 'kaminari', banner: PAGINATION_TYPES.keys.join('|')

    def update_config_file
      config_file = Rails.root.join('config', 'rbox_api.yml')

      # Load existing configuration
      config = YAML.load_file(config_file)
      model_name = ask('Enter the model name (e.g., user, post):').downcase

      # Append or update the pagination configuration
      config['paths'][model_name] ||= {}
      config['paths'][model_name]['pagination'] = pagination_type

      # Write back to the config file
      File.open(config_file, 'w') { |f| f.write(config.to_yaml) }
      puts "Updated #{model_name} pagination to #{pagination_type} in #{config_file}."
    end

    def create_pagination_module
      unless PAGINATION_TYPES.keys.include?(pagination_type)
        raise(RboxAPI::Errors, "Unsupported pagination type: #{pagination_type}")
      end

      copy_pagination_module
      copy_initializer_config
    end

    private

    def copy_pagination_module
      pagination_module = "lib/pagination/#{pagination_type}.rb"
      copy_file "#{pagination_type}.rb", pagination_module
      puts "Generated pagination module at #{pagination_module}."
    end

    def copy_initializer_config
      config_file = PAGINATION_TYPES[pagination_type][:config_file]
      return unless config_file.present?

      pagination_config = "config/initializers/#{config_file}"
      copy_file "config/#{config_file}", pagination_config
      puts "Generated pagination config file at #{pagination_config}."
    end
  end
end
