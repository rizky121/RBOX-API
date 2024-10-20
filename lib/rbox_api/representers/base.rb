# frozen_string_literal: true

require 'grape-entity'

module RboxAPI
  module Representers
    class Base < ::Grape::Entity
      root 'data', 'data'
    end
  end
end
