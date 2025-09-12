require "application_system_test_case"

class SeekritsTest < ApplicationSystemTestCase
  setup do
    @seekrit = seekrits(:one)
  end

  test "visiting the index" do
    visit seekrits_url
    assert_selector "h1", text: "Seekrits"
  end

  test "should create seekrit" do
    visit seekrits_url
    click_on "New seekrit"

    fill_in "Content", with: @seekrit.content
    fill_in "Title", with: @seekrit.title
    click_on "Create Seekrit"

    assert_text "Seekrit was successfully created"
    click_on "Back"
  end

  test "should update Seekrit" do
    visit seekrit_url(@seekrit)
    click_on "Edit this seekrit", match: :first

    fill_in "Content", with: @seekrit.content
    fill_in "Title", with: @seekrit.title
    click_on "Update Seekrit"

    assert_text "Seekrit was successfully updated"
    click_on "Back"
  end

  test "should destroy Seekrit" do
    visit seekrit_url(@seekrit)
    click_on "Destroy this seekrit", match: :first

    assert_text "Seekrit was successfully destroyed"
  end
end
