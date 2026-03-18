require "rails_helper"

RSpec.describe "Api::V1::Packages", type: :request do
  describe "GET /api/v1/packages" do
    it "returns all packages" do
      create_list(:package, 3)

      get "/api/v1/packages"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe "POST /api/v1/packages" do
    it "creates a standard package" do
      params = { package: { width: 50, height: 50, length: 50, mass: 5 } }

      post "/api/v1/packages", params: params

      expect(response).to have_http_status(:created)
      body = JSON.parse(response.body)
      expect(body["stack"]).to eq("STANDARD")
    end

    it "creates a rejected package" do
      params = { package: { width: 200, height: 200, length: 200, mass: 25 } }

      post "/api/v1/packages", params: params

      expect(response).to have_http_status(:created)
      body = JSON.parse(response.body)
      expect(body["stack"]).to eq("REJECTED")
    end

    it "returns errors for invalid params" do
      params = { package: { width: -1, height: 50, length: 50, mass: 5 } }

      post "/api/v1/packages", params: params

      expect(response).to have_http_status(:unprocessable_entity)
      body = JSON.parse(response.body)
      expect(body["errors"]).to be_present
    end
  end

  describe "POST /api/v1/sort" do
    it "returns the correct stack without persisting" do
      post "/api/v1/sort", params: { width: 100, height: 100, length: 100, mass: 5 }

      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["stack"]).to eq("SPECIAL")
      expect(Package.count).to eq(0)
    end
  end
end
