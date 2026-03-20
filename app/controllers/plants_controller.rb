class PlantsController < ApplicationController
  def index
    @plants = Plant.includes(:category, :care_guide)

    # 🔍 Search
    if params[:search].present?
      @plants = @plants.where("name LIKE ?", "%#{params[:search]}%")
    end

    # 🌿 Filter by Category
    if params[:category_id].present?
      @plants = @plants.where(category_id: params[:category_id])
    end

    # 📄 Pagination
    @plants = @plants.page(params[:page]).per(5)
  end

  def show
    @plant = Plant.find(params[:id])
  end
end
