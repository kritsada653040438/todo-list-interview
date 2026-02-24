require "application_system_test_case"

class Todo2sTest < ApplicationSystemTestCase
  setup do
    @todo2 = todo2s(:one)
  end

  test "visiting the index" do
    visit todo2s_url
    assert_selector "h1", text: "Todo2s"
  end

  test "should create todo2" do
    visit todo2s_url
    click_on "New todo2"

    fill_in "Explan", with: @todo2.explan
    check "Pass" if @todo2.pass
    fill_in "Todo", with: @todo2.todo
    click_on "Create Todo2"

    assert_text "Todo2 was successfully created"
    click_on "Back"
  end

  test "should update Todo2" do
    visit todo2_url(@todo2)
    click_on "Edit this todo2", match: :first

    fill_in "Explan", with: @todo2.explan
    check "Pass" if @todo2.pass
    fill_in "Todo", with: @todo2.todo
    click_on "Update Todo2"

    assert_text "Todo2 was successfully updated"
    click_on "Back"
  end

  test "should destroy Todo2" do
    visit todo2_url(@todo2)
    click_on "Destroy this todo2", match: :first

    assert_text "Todo2 was successfully destroyed"
  end
end
