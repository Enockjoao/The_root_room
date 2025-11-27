require 'rails_helper'

RSpec.describe "books/new", type: :view do
  before(:each) do
    assign(:book, Book.new(
      title: "MyString",
      description: "MyText",
      cover_image: "MyString",
      category: "MyString",
      status: "MyString",
      author: nil
    ))
  end

  it "renders new book form" do
    render

    assert_select "form[action=?][method=?]", books_path, "post" do
      assert_select "input[name=?]", "book[title]"

      assert_select "textarea[name=?]", "book[description]"

      assert_select "input[name=?]", "book[cover_image]"

      assert_select "input[name=?]", "book[category]"

      assert_select "input[name=?]", "book[status]"

      assert_select "input[name=?]", "book[author_id]"
    end
  end
end
