require 'rails_helper'

RSpec.describe PurchaseInvoice, type: :model do
  describe "validations" do
    it { should validate_presence_of(:email) }
    it { should validate_presence_of(:amount_paid) }
  end

  describe "associations" do
    it { should have_many(:invoice_items).dependent(:destroy) }
  end
end
