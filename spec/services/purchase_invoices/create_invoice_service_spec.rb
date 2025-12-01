require 'rails_helper'

RSpec.describe PurchaseInvoices::CreateInvoiceService do
  let!(:product) { Product.create!(name: "Biscuit", product_code: "PRD-001", stock_available: 10, price: 100, tax: 5) }

  let(:valid_params) do
    {
      email: "test@example.com",
      amount_paid: 6000,
      received_denomination: { "500" => "12" },
      items: [
        { product_id: product.product_code, quantity: 2 }
      ]
    }
  end

  it "creates a purchase invoice successfully" do
    service = described_class.new(valid_params)
    result = service.call

    expect(result).to be_persisted
    expect(result.total_amount).to eq(210) # 200 + 10 tax
  end

  it "fails when quantity exceeds stock" do
    invalid_params = valid_params.dup
    invalid_params[:items][0][:quantity] = 50

    service = described_class.new(invalid_params)
    result = service.call

    expect(result).not_to be_persisted
    expect(result.errors.full_messages.first).to match(/Not enough stock/)
  end

  it "fails when amount paid is less than total amount" do
    invalid_params = valid_params.merge(amount_paid: 10)

    service = described_class.new(invalid_params)
    result = service.call

    expect(result).not_to be_persisted
    expect(result.errors.full_messages.first).to match(/Customer paid less than/)
  end
end
