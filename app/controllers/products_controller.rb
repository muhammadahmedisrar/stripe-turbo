class ProductsController < ApplicationController
  def index
    @products = Product.active
  end

  def show
    @product = Product.find(params[:id])
    
    respond_to do |format|
      format.html
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "product_#{@product.id}",
          partial: "products/product_card",
          locals: { product: @product, expanded: true }
        )
      end
    end
  end
end
