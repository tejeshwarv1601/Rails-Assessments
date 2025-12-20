class OrdersController < ApplicationController
  before_action :authenticate_user!
  def index
    @orders = current_user.orders.order(created_at: :desc)
  end
  
  def create
    @product = Product.find(params[:product_id])
    
    # 1. Create the Order
    @order = current_user.orders.build(
      total_price: @product.price,
      status: :pending
    )

    if @order.save
      # 2. Link the product to the order
      @order.order_items.create(product: @product, quantity: 1)
      
      # 3. Create initial delivery details
      @order.create_delivery_detail(address: "Default User Address", estimated_time: 1.hour.from_now)
      
      redirect_to root_path, notice: "Order for #{@product.name} placed successfully!"
    else
      redirect_to store_path(@product.store), alert: "Unable to place order."
    end
  end
end