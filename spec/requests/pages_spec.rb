require 'rails_helper'

RSpec.describe "Pages", type: :request do
  describe "GET /home" do
    it "returns http success" do
      get "/pages/home"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /about_contact" do
    it "returns http success" do
      get "/pages/about_contact"
      expect(response).to have_http_status(:success)
    end
  end
end
