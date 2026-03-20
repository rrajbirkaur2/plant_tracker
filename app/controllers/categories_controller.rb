class CategoriesController < ApplicationController
  def index
    @categories = Category.all
  end

  def show
    @category = Category.find(params[:id])
    @plants = @category.plants.page(params[:page]).per(6)
  end
end
