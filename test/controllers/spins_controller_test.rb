require "test_helper"

class SpinsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @starting_deposit = 1250
    post spins_path
    session[:deposit] = @starting_deposit
  end

  test "should create a spin and update deposit via turbo stream" do
    assert_difference("Spin.count", 1) do
      post spins_path, params: {}, as: :turbo_stream
    end

    assert_response :success
    assert_match "text/vnd.turbo-stream.html", @response.media_type

    spin = assigns(:spin)
    new_deposit = session[:deposit]
    assert new_deposit >= 0, "Deposit should not be negative"
    assert_includes Spin::SYMBOLS, spin.values.first, "Spin values should be valid symbols"

    assert_match /turbo-stream action="replace" target="slots"/, @response.body
    assert_match /turbo-stream action="update" target="deposit"/, @response.body
    assert_match /turbo-stream action="update" target="jackpot_flash"/, @response.body
  end

  test "should destroy deposit and update via turbo stream" do
    delete spins_path, as: :turbo_stream
    assert_response :success
    assert_match "text/vnd.turbo-stream.html", @response.media_type
    assert_match /turbo-stream action="update" target="deposit"/, @response.body
  end
end
