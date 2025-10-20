require "application_system_test_case"

class MetiersTest < ApplicationSystemTestCase
  setup do
    @metier = metiers(:one)
  end

  test "visiting the index" do
    visit metiers_url
    assert_selector "h1", text: "Metiers"
  end

  test "should create metier" do
    visit metiers_url
    click_on "New metier"

    click_on "Create Metier"

    assert_text "Metier was successfully created"
    click_on "Back"
  end

  test "should update Metier" do
    visit metier_url(@metier)
    click_on "Edit this metier", match: :first

    click_on "Update Metier"

    assert_text "Metier was successfully updated"
    click_on "Back"
  end

  test "should destroy Metier" do
    visit metier_url(@metier)
    click_on "Destroy this metier", match: :first

    assert_text "Metier was successfully destroyed"
  end
end
