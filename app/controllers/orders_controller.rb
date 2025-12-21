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
      @order.order_items.create(product: @product, quantity: 1)
      
      @order.create_delivery_detail(address: "Default User Address", estimated_time: 1.hour.from_now)
      
      redirect_to root_path, notice: "Order for #{@product.name} placed successfully!"
    else
      redirect_to store_path(@product.store), alert: "Unable to place order."
    end
  end

  def update
    @order = Order.find(params[:id])

    if (current_user_admin? || current_user.store.owner?) && params[:status]
      @order.update(status: params[:status])
      redirect_to admin_dashboard_path, notice: "Order status updated to #{@order.status.humanize}."
    elsif @order.user == current_user && params[:status] == "Cancelled"
      @order.update(status: :Cancelled)
      redirect_to order_path, notice: "Order has been cancelled."
    end
  end
end