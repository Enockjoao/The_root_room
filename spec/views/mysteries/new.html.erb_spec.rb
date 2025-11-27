require 'rails_helper'

RSpec.describe "mysteries/new", type: :view do
  before(:each) do
    assign(:mystery, Mystery.new(
      title: "MyString",
      description: "MyText",
      difficulty_level: "MyString",
      book: nil,
      user: nil
    ))
  end

  it "renders new mystery form" do
    render

    assert_select "form[action=?][method=?]", mysteries_path, "post" do
      assert_select "input[name=?]", "mystery[title]"

      assert_select "textarea[name=?]", "mystery[description]"

      assert_select "input[name=?]", "mystery[difficulty_level]"

      assert_select "input[name=?]", "mystery[book_id]"

      assert_select "input[name=?]", "mystery[user_id]"
    end
  end
end
