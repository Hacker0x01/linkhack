ENV['RAILS_ENV'] ||= 'test'
require File.expand_path('../../config/environment', __FILE__)
abort("Specs must run in the test environment, not #{Rails.env}") unless Rails.env.test?

ActiveRecord::Migration.maintain_test_schema!

RSpec.configure do |config|
  config.around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end
end
