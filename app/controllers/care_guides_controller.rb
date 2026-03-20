class CareGuidesController < ApplicationController
  def index
    @care_guides = CareGuide.all
  end

  def show
    @care_guide = CareGuide.find(params[:id])
  end
end
