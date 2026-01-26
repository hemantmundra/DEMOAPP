class ClothingItemsController < ApplicationController
  before_action :set_clothing_item, only: [:show, :edit, :update, :destroy]
  before_action :set_filter_options, only: [:index]

  def index
    @clothing_items = ClothingItem
      .search(params[:q])
      .by_category(params[:category])
      .by_color(params[:color])
      .with_tags(params[:tags])
      .sorted_by(params[:sort])
  end

  def show
  end

  def new
    @clothing_item = ClothingItem.new
  end

  def create
    @clothing_item = ClothingItem.new(clothing_item_params)

    if @clothing_item.save
      redirect_to clothing_items_path, notice: "Clothing item was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # Handle individual image removal
    if params[:purge_image_id].present?
      image = @clothing_item.images.find_by(id: params[:purge_image_id])
      image&.purge
      redirect_to edit_clothing_item_path(@clothing_item), notice: "Image removed."
      return
    end

    if @clothing_item.update(clothing_item_params)
      redirect_to clothing_items_path, notice: "Clothing item was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @clothing_item.destroy
    redirect_to clothing_items_path, notice: "Clothing item was successfully deleted."
  end

  private

  def set_clothing_item
    @clothing_item = ClothingItem.find(params[:id])
  end

  def set_filter_options
    @categories = ClothingItem.distinct_categories
    @colors = ClothingItem.distinct_colors
    @all_tags = ClothingItem.all_tags
  end

  def clothing_item_params
    params.require(:clothing_item).permit(:name, :category, :color, :brand, :purchase_date, :tags_string, images: [])
  end
end
