require 'rails_helper'

RSpec.describe "Products", type: :request do
  let!(:product) { Product.create!(name: "Biscuit", product_code: "PRD-001", stock_available: 20, price: 100, tax: 5) }

  describe "GET /index" do
    it "returns a success response" do
      get products_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /show" do
    it "returns a success response" do
      get product_path(product)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /create" do
    it "creates a product" do
      expect {
        post products_path, params: { product: { name: "Jam", product_code: "PRD-002", stock_available: 10, price: 50, tax: 5 } }
      }.to change(Product, :count).by(1)
    end
  end

  describe "PATCH /update" do
    it "updates the product" do
      patch product_path(product), params: { product: { name: "New Biscuit" } }
      expect(product.reload.name).to eq("New Biscuit")
    end
  end

  describe "DELETE /destroy" do
    it "deletes the product" do
      expect {
        delete product_path(product)
      }.to change(Product, :count).by(-1)
    end
  end
end
