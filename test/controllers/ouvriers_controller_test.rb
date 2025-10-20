require "test_helper"

class OuvriersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @ouvrier = ouvriers(:one)
  end

  test "should get index" do
    get ouvriers_url
    assert_response :success
  end

  test "should get new" do
    get new_ouvrier_url
    assert_response :success
  end

  test "should create ouvrier" do
    assert_difference("Ouvrier.count") do
      post ouvriers_url, params: { ouvrier: {} }
    end

    assert_redirected_to ouvrier_url(Ouvrier.last)
  end

  test "should show ouvrier" do
    get ouvrier_url(@ouvrier)
    assert_response :success
  end

  test "should get edit" do
    get edit_ouvrier_url(@ouvrier)
    assert_response :success
  end

  test "should update ouvrier" do
    patch ouvrier_url(@ouvrier), params: { ouvrier: {} }
    assert_redirected_to ouvrier_url(@ouvrier)
  end

  test "should destroy ouvrier" do
    assert_difference("Ouvrier.count", -1) do
      delete ouvrier_url(@ouvrier)
    end

    assert_redirected_to ouvriers_url
  end
end
