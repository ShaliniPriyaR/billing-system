class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name
      t.string :product_code
      t.integer :stock_available
      t.float :price
      t.float :tax

      t.timestamps
    end
  end
end
