class PurchaseInvoice < ApplicationRecord
    validates :email, presence: true
    validates :invoice_number, presence: true, uniqueness: true
    validates :amount_paid, presence: true, numericality: {greater_than_or_equal_to: 0}

    has_many :invoice_items, dependent: :destroy

    before_validation :generate_invoice_number, on: :create

    def generate_invoice_number
        return if invoice_number.present?

        last_number = PurchaseInvoice.maximum(:id).to_i + 1
        self.invoice_number = "INV-#{last_number.to_s.rjust(3, '0')}"
    end
end
