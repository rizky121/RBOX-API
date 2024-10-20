# frozen_string_literal: true

module RboxAPI
  class Engine < ::Rails::Engine
    isolate_namespace RboxAPI

    # generators do
    #   nil
    # end

    # config.generators do |g|
    #   g.orm             :active_record
    #   g.template_engine :erb
    #   g.test_framework  :test_unit, fixture: false
    #   g.stylesheets     false
    #   g.javascripts     false
    #   g.helper          false
    #   g.assets          false

    #   g.generator :install, 'rbox_api:install_generator', source_root: __dir__
    # end
  end
end
