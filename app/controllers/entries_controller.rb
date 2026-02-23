class EntriesController < ApplicationController
  def new
    @entry = Entry.new(place_id: params[:place_id])
    @place = Place.find(params[:place_id])
  end

  def create
    @entry = Entry.new(params[:entry])
    if @entry.save
      redirect_to place_path(@entry.place_id)
    else
      @place = Place.find(@entry.place_id)
      render :new
    end
  end
end
