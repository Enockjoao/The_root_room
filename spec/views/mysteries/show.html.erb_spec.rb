require 'rails_helper'

RSpec.describe "mysteries/show", type: :view do
  before(:each) do
    assign(:mystery, Mystery.create!(
      title: "Title",
      description: "MyText",
      difficulty_level: "Difficulty Level",
      book: nil,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Difficulty Level/)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
