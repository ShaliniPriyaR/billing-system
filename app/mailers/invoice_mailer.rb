class InvoiceMailer < ApplicationMailer
    default from: "billing_system_project@dummy.com"

    def send_email(purchase_invoice)
        @invoice = purchase_invoice
        mail(
        to: @invoice.email,
        subject: "Invoice #{@invoice.invoice_number}"
        )
    end
end
