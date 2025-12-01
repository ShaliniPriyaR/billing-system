json.extract! product, :id, :name, :product_code, :stock_available, :price, :tax, :created_at, :updated_at
json.url product_url(product, format: :json)
