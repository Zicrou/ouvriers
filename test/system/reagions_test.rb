require "application_system_test_case"

class ReagionsTest < ApplicationSystemTestCase
  setup do
    @reagion = reagions(:one)
  end

  test "visiting the index" do
    visit reagions_url
    assert_selector "h1", text: "Reagions"
  end

  test "should create reagion" do
    visit reagions_url
    click_on "New reagion"

    click_on "Create Reagion"

    assert_text "Reagion was successfully created"
    click_on "Back"
  end

  test "should update Reagion" do
    visit reagion_url(@reagion)
    click_on "Edit this reagion", match: :first

    click_on "Update Reagion"

    assert_text "Reagion was successfully updated"
    click_on "Back"
  end

  test "should destroy Reagion" do
    visit reagion_url(@reagion)
    click_on "Destroy this reagion", match: :first

    assert_text "Reagion was successfully destroyed"
  end
end
