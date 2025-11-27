require 'rails_helper'

RSpec.describe "mysteries/edit", type: :view do
  let(:mystery) {
    Mystery.create!(
      title: "MyString",
      description: "MyText",
      difficulty_level: "MyString",
      book: nil,
      user: nil
    )
  }

  before(:each) do
    assign(:mystery, mystery)
  end

  it "renders the edit mystery form" do
    render

    assert_select "form[action=?][method=?]", mystery_path(mystery), "post" do
      assert_select "input[name=?]", "mystery[title]"

      assert_select "textarea[name=?]", "mystery[description]"

      assert_select "input[name=?]", "mystery[difficulty_level]"

      assert_select "input[name=?]", "mystery[book_id]"

      assert_select "input[name=?]", "mystery[user_id]"
    end
  end
end
