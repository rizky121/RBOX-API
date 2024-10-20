# frozen_string_literal: true

require 'test_helper'
require 'generators/rbox_api/pagination_config_generator'

module RboxAPI
  class PaginationConfigGeneratorTest < Rails::Generators::TestCase
    tests PaginationConfigGenerator
    destination Rails.root.join('tmp/generators')
    setup :prepare_destination

    # test "generator runs without errors" do
    #   assert_nothing_raised do
    #     run_generator ["arguments"]
    #   end
    # end
  end
end
