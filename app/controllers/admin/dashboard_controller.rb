class Admin::DashboardController < ApplicationController
  before_action :authorize_admin!

  def index
    @users = User.order(created_at: :desc)
    @stores = Store.all
    @total_orders = Order.count
    @orders = Order.includes(:user).all
  end
end
