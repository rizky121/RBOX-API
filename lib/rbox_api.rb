# frozen_string_literal: true

require 'rbox_api/version'
require 'rbox_api/engine'
require 'grape'
require 'grape_on_rails_routes'
require 'grape-route-helpers'
require 'grape-swagger'
require 'grape-swagger-entity'

module RboxAPI
  module Modules
    autoload :Search, 'rbox_api/modules/search'
    autoload :StrongParameters, 'rbox_api/modules/strong_parameters'
    autoload :CrudHelper, 'rbox_api/modules/crud_helper'
    autoload :Crud, 'rbox_api/modules/crud'
  end

  module Representers
    autoload :Base, 'rbox_api/representers/base'
    autoload :Resource, 'rbox_api/representers/resource'
  end

  autoload :GenericAPI, 'rbox_api/generic_api'

  # Error classes
  autoload :Errors, 'rbox_api/errors'
  # Your code goes here...
end

require 'rbox_api/railstie'
