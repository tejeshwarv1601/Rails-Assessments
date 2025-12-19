class AddConstraintsToCoreTables < ActiveRecord::Migration[8.1]
  def change
    # Ensure emails are unique and not null
    change_column_null :users, :email, false
    add_index :users, :email, unique: true
    change_column_null :users, :password_digest, false

    # Ensure stores have names and addresses
    change_column_null :stores, :name, false
    change_column_null :stores, :address, false

    # Ensure products have prices and names
    change_column_null :products, :name, false
    change_column_null :products, :price, false

    # Ensure orders have a total price and status
    change_column_null :orders, :total_price, false
    change_column_null :orders, :status, false
  end
end