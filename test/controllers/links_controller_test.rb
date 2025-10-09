require "test_helper"

class LinksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "should get index" do
    get links_url
    assert_response :success
  end

  test "should create link" do 
    assert_difference("Link.count") do
      post links_url, params: { link: { original_url: "https://www.example.com" } }
    end
    assert_redirected_to links_url
  end

  test "should redirect to original url" do 
    link = links(:one)
    get redirect_url(short_code: link.short_code)
    assert_redirected_to link.original_url
  end
end
