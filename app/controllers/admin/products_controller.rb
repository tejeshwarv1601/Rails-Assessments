class Admin::ProductsController < ApplicationController
  before_action :authorize_admin!
  before_action :set_store
  before_action :set_product, only: [:edit, :update, :destroy]

  def index
    @products = @store.products
  end

  def new
    @product = @store.products.build
  end

  def create
    @product = @store.products.build(product_params)
    if @product.save
      redirect_to admin_store_path(@store), notice: "Product added successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @product.update(product_params)
      redirect_to admin_store_path(@store), notice: "Product updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to admin_store_path(@store), notice: "Product removed."
  end

  private

  def set_store
    @store = Store.find(params[:store_id])
  end

  def set_product
    @product = @store.products.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:name, :price)
  end
end
