class CreateDeliveryDetails < ActiveRecord::Migration[8.1]
  def change
    create_table :delivery_details do |t|
      t.references :order, null: false, foreign_key: true
      t.text :address
      t.datetime :estimated_time

      t.timestamps
    end
  end
end
