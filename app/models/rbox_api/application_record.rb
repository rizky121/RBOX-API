# frozen_string_literal: true

module RboxAPI
  class ApplicationRecord < ActiveRecord::Base
    self.abstract_class = true
  end
end
