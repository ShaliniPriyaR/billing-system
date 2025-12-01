class CreateInvoiceItems < ActiveRecord::Migration[8.1]
  def change
    create_table :invoice_items do |t|
      t.references :product, null: false, foreign_key: true
      t.references :purchase_invoice, null: false, foreign_key: true
      t.integer :quantity
      t.float :unit_price
      t.float :tax

      t.timestamps
    end
  end
end
