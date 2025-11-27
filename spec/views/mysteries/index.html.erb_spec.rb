require 'rails_helper'

RSpec.describe "mysteries/index", type: :view do
  before(:each) do
    assign(:mysteries, [
      Mystery.create!(
        title: "Title",
        description: "MyText",
        difficulty_level: "Difficulty Level",
        book: nil,
        user: nil
      ),
      Mystery.create!(
        title: "Title",
        description: "MyText",
        difficulty_level: "Difficulty Level",
        book: nil,
        user: nil
      )
    ])
  end

  it "renders a list of mysteries" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Difficulty Level".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
