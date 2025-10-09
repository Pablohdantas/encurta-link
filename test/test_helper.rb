ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors, with: :threads)

    fixtures :all

    def sign_in_as(user)
      post session_url, params: { email_address: user.email_address, password: "password" }
    end
  end
end
