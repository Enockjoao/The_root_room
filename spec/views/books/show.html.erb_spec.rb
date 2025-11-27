require 'rails_helper'

RSpec.describe "books/show", type: :view do
  before(:each) do
    assign(:book, Book.create!(
      title: "Title",
      description: "MyText",
      cover_image: "Cover Image",
      category: "Category",
      status: "Status",
      author: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Cover Image/)
    expect(rendered).to match(/Category/)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(//)
  end
end
