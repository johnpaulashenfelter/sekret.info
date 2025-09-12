require "test_helper"

class SeekritsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @seekrit = seekrits(:one)
  end

  test "should get index" do
    get seekrits_url
    assert_response :success
  end

  test "should get new" do
    get new_seekrit_url
    assert_response :success
  end

  test "should create seekrit" do
    assert_difference("Seekrit.count") do
      post seekrits_url, params: { seekrit: { content: @seekrit.content, title: @seekrit.title } }
    end

    assert_redirected_to seekrit_url(Seekrit.last)
  end

  test "should show seekrit" do
    get seekrit_url(@seekrit)
    assert_response :success
  end

  test "should get edit" do
    get edit_seekrit_url(@seekrit)
    assert_response :success
  end

  test "should update seekrit" do
    patch seekrit_url(@seekrit), params: { seekrit: { content: @seekrit.content, title: @seekrit.title } }
    assert_redirected_to seekrit_url(@seekrit)
  end

  test "should destroy seekrit" do
    assert_difference("Seekrit.count", -1) do
      delete seekrit_url(@seekrit)
    end

    assert_redirected_to seekrits_url
  end
end
