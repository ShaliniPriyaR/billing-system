require 'rails_helper'

RSpec.describe "PurchaseInvoices", type: :request do
  let!(:product) { Product.create!(name: "Biscuit", product_code: "PRD-001", stock_available: 10, price: 100, tax: 5) }

  describe "POST /create" do
    it "creates an invoice successfully" do
      params = {
        purchase_invoice: {
          email: "test@example.com",
          amount_paid: 500,
          received_denomination: { "500" => "1" },
          items: [{ product_id: "PRD-001", quantity: 1 }]
        }
      }

      expect {
        post purchase_invoices_path, params: params
      }.to change(PurchaseInvoice, :count).by(1)
    end

    it "fails when no products are selected" do
      params = {
        purchase_invoice: {
          email: "test@example.com",
          amount_paid: 500,
          received_denomination: { "500" => "1" },
          items: []
        }
      }

      post purchase_invoices_path, params: params
      expect(response.body).to include("At least one product must be selected.")
    end
  end
end
