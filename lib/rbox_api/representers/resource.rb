# frozen_string_literal: true

module RboxAPI
  module Representers
    class Resource < Base
      expose :id
      expose :created_at
      expose :updated_at
    end
  end
end
