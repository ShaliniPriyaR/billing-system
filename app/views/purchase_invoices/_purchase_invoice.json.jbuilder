json.extract! purchase_invoice, :id, :invoice_number, :email, :amount, :total_amount, :tax_amount, :amount_paid, :received_denomination, :balance_denomination, :created_at, :updated_at
json.url purchase_invoice_url(purchase_invoice, format: :json)
