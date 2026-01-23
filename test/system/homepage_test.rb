require "application_system_test_case"

class HomepageTest < ApplicationSystemTestCase
	test "visiting the homepage shows JACKPOT message" do
		visit root_path

		assert_selector "h1", text: "JACKPOT"
	end
end
