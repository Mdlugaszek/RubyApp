require "test_helper"

class ForumThreadsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get forum_threads_index_url
    assert_response :success
  end

  test "should get show" do
    get forum_threads_show_url
    assert_response :success
  end

  test "should get new" do
    get forum_threads_new_url
    assert_response :success
  end

  test "should get create" do
    get forum_threads_create_url
    assert_response :success
  end
end
