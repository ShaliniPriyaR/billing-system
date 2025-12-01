class InvoiceItem < ApplicationRecord
  belongs_to :product
  belongs_to :purchase_invoice
  
  validates :quantity, presence: true, numericality: {greater_than: 0}
end
