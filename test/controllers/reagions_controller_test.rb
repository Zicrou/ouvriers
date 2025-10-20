require "test_helper"

class ReagionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @reagion = reagions(:one)
  end

  test "should get index" do
    get reagions_url
    assert_response :success
  end

  test "should get new" do
    get new_reagion_url
    assert_response :success
  end

  test "should create reagion" do
    assert_difference("Reagion.count") do
      post reagions_url, params: { reagion: {} }
    end

    assert_redirected_to reagion_url(Reagion.last)
  end

  test "should show reagion" do
    get reagion_url(@reagion)
    assert_response :success
  end

  test "should get edit" do
    get edit_reagion_url(@reagion)
    assert_response :success
  end

  test "should update reagion" do
    patch reagion_url(@reagion), params: { reagion: {} }
    assert_redirected_to reagion_url(@reagion)
  end

  test "should destroy reagion" do
    assert_difference("Reagion.count", -1) do
      delete reagion_url(@reagion)
    end

    assert_redirected_to reagions_url
  end
end
