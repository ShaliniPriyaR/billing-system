Billing System – Ruby on Rails

A simple billing system that allows CRUD operations of products and generate purchase invoices.
Includes validations, email invoice sending, and Rspec.

Steps to clone and test:
git clone https://github.com/ShaliniPriyaR/billing-system.git
cd billing-system
bundle install
rails db:create
rails db:migrate
rails server
Visit http://localhost:3000
Here you can create products first and then create the purchase invoices.
I have implemented few Frontend Validations for invoice creation:
    Mandatory fields, Add new product row can only be of the count of products, Products cannot be repeated, Denomination and cash paid should match
Backend Validations:
    Amount Comparisons, Mandatory fields.
For Verification of Mail using Mailcatcher:
    gem install mailcatcher
    mailcatcher #start mailcatcher
    visit http://127.0.0.1:1080 
Rspec:
    run rspec

