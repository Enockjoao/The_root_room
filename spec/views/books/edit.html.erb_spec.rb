require 'rails_helper'

RSpec.describe "books/edit", type: :view do
  let(:book) {
    Book.create!(
      title: "MyString",
      description: "MyText",
      cover_image: "MyString",
      category: "MyString",
      status: "MyString",
      author: nil
    )
  }

  before(:each) do
    assign(:book, book)
  end

  it "renders the edit book form" do
    render

    assert_select "form[action=?][method=?]", book_path(book), "post" do
      assert_select "input[name=?]", "book[title]"

      assert_select "textarea[name=?]", "book[description]"

      assert_select "input[name=?]", "book[cover_image]"

      assert_select "input[name=?]", "book[category]"

      assert_select "input[name=?]", "book[status]"

      assert_select "input[name=?]", "book[author_id]"
    end
  end
end
