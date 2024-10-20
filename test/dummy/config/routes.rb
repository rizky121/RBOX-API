# frozen_string_literal: true

Rails.application.routes.draw do
  mount RboxAPI::Engine => "/rbox_api"
end
