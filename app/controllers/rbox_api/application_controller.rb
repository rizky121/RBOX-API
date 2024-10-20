# frozen_string_literal: true

module RboxAPI
  class ApplicationController < ActionController::Base
    include Pagy::Backend
  end
end
