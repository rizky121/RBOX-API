# frozen_string_literal: true

RboxAPI::Engine.routes.draw do
  mount RboxAPI::GenericAPI => '/api'
end
