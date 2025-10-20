require "application_system_test_case"

class OuvriersTest < ApplicationSystemTestCase
  setup do
    @ouvrier = ouvriers(:one)
  end

  test "visiting the index" do
    visit ouvriers_url
    assert_selector "h1", text: "Ouvriers"
  end

  test "should create ouvrier" do
    visit ouvriers_url
    click_on "New ouvrier"

    click_on "Create Ouvrier"

    assert_text "Ouvrier was successfully created"
    click_on "Back"
  end

  test "should update Ouvrier" do
    visit ouvrier_url(@ouvrier)
    click_on "Edit this ouvrier", match: :first

    click_on "Update Ouvrier"

    assert_text "Ouvrier was successfully updated"
    click_on "Back"
  end

  test "should destroy Ouvrier" do
    visit ouvrier_url(@ouvrier)
    click_on "Destroy this ouvrier", match: :first

    assert_text "Ouvrier was successfully destroyed"
  end
end
