class PurchaseInvoicesController < ApplicationController
  before_action :set_purchase_invoice, only: :show
  before_action :fetch_products, only: %i[new create]

  # GET /purchase_invoices or /purchase_invoices.json
  def index
    if params[:email].present?
      @purchase_invoices = PurchaseInvoice.where("email ILIKE ?", "%#{params[:email]}%")
    else
      @purchase_invoices = PurchaseInvoice.all
    end
  end

  # GET /purchase_invoices/1 or /purchase_invoices/1.json
  def show
  end

  def new
    @purchase_invoice = PurchaseInvoice.new
  end

  # POST /purchase_invoices or /purchase_invoices.json
  def create
    service = PurchaseInvoices::CreateInvoiceService.new(purchase_invoice_params)
    @purchase_invoice = service.call

    respond_to do |format|
      if @purchase_invoice.persisted?
        InvoiceMailer.send_email(@purchase_invoice).deliver_later

        format.html { redirect_to @purchase_invoice, notice: "Purchase invoice was successfully created." }
        format.turbo_stream { redirect_to @purchase_invoice, status: :see_other }
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "purchase_invoice_form",
            partial: "purchase_invoices/form",
            locals: {
              purchase_invoice: @purchase_invoice,
              products: @products,
              product_count: @product_count
            }
          )
        end

        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_purchase_invoice
      @purchase_invoice = PurchaseInvoice.find(params.expect(:id))
    end

    def fetch_products
      @products = Product.all
      @product_count = @products.count
    end

    def purchase_invoice_params
      params.require(:purchase_invoice).permit(
        :invoice_number,
        :email,
        :amount_paid,
        { received_denomination: {} }, 
        { 
          items: [
            :product_id, :quantity
          ]
        } 
      )
    end
end
