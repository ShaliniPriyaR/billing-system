class CreatePurchaseInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :purchase_invoices do |t|
      t.string :invoice_number
      t.string :email
      t.decimal :amount
      t.float :total_amount
      t.float :tax_amount
      t.float :amount_paid
      t.jsonb :received_denomination
      t.jsonb :balance_denomination

      t.timestamps
    end
  end
end
