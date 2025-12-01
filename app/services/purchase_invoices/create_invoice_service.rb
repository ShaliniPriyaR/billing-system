module PurchaseInvoices
    class CreateInvoiceService
        def initialize(params)
            @params = params.deep_dup
        end

        def call
            begin
                invoice_params, item_params = serialize_params(@params)
                ActiveRecord::Base.transaction do
                @purchase_invoice = PurchaseInvoice.new(invoice_params)
                unless @purchase_invoice.save
                    raise ActiveRecord::Rollback
                end

                create_update_items_products(item_params)
                end
            rescue StandardError => e
                Rails.logger.error e.message
                @purchase_invoice ||= PurchaseInvoice.new
                @purchase_invoice.errors.add(:base, e.message)
            end
            @purchase_invoice
        end

        private

        def serialize_params(params)
            invoice_params = params.except(:items)
            item_params = params[:items] || []
            raise "At least one product must be selected." if item_params.blank?

            amount, tax_amount, total_amount = calculate_amounts(item_params)
            invoice_params[:amount] = amount
            invoice_params[:tax_amount] = tax_amount
            invoice_params[:total_amount] = total_amount
            invoice_params[:balance_denomination] = calculate_balance_denomination(invoice_params[:amount_paid].to_f, invoice_params[:total_amount])
            [invoice_params, item_params]
        end

        def calculate_amounts(item_params)
            amount = 0.to_f
            tax_amount = 0.to_f
            item_params.each do |item|
                item_product = Product.find_by(product_code: item[:product_id])
                item_amount = (item_product.price * item[:quantity].to_i)
                item_tax_amount = (item_amount * item_product.tax) / 100
                amount += item_amount
                tax_amount += item_tax_amount
            end
            [amount, tax_amount, (amount+tax_amount)]
        end

        def calculate_balance_denomination(amount_paid, total_amount)
            raise "Customer paid less than total amount" if amount_paid < total_amount

            return {} if amount_paid == total_amount

            balance_amount_payable = (amount_paid - total_amount).to_i
            balance_denomination = {}
            denomination_values = [500, 50, 20, 10, 5, 2, 1]
            denomination_values.each do |value|
                count = balance_amount_payable/value
                if count > 0
                    balance_denomination[value] = count
                    balance_amount_payable = balance_amount_payable % value
                end
            end
            balance_denomination
        end

        def create_update_items_products(item_params)
            item_params.each do |item|
                product = Product.find_by(product_code: item[:product_id])
                quantity = item[:quantity].to_i

                if product.stock_available < quantity
                    raise "Not enough stock for #{product.name}"
                end

                product.update!(stock_available: product.stock_available - quantity)

                @purchase_invoice.invoice_items.create!(
                    product_id: product.id,
                    quantity: quantity,
                    unit_price: product.price,
                    tax: product.tax,
                )
            end
        end
    end
end