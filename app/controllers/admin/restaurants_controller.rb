# frozen_string_literal: true

module Admin
  # Admin Restaurants Controller - Full CRUD for restaurants
  class RestaurantsController < ApplicationController
    before_action :require_admin!
    before_action :set_restaurant, only: [:show, :edit, :update, :destroy]

    # GET /admin/restaurants
    def index
      @restaurants = Restaurant.all.order(:name)
    end

    # GET /admin/restaurants/:id
    def show
      @tables = @restaurant.tables.order(:table_number)
    end

    # GET /admin/restaurants/new
    def new
      @restaurant = Restaurant.new
    end

    # POST /admin/restaurants
    def create
      @restaurant = Restaurant.new(restaurant_params)
      if @restaurant.save
        redirect_to admin_restaurant_path(@restaurant),
                    notice: "Restaurant '#{@restaurant.name}' was successfully created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    # GET /admin/restaurants/:id/edit
    def edit
    end

    # PATCH/PUT /admin/restaurants/:id
    def update
      if @restaurant.update(restaurant_params)
        redirect_to admin_restaurant_path(@restaurant),
                    notice: "Restaurant '#{@restaurant.name}' was successfully updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    # DELETE /admin/restaurants/:id
    def destroy
      name = @restaurant.name
      @restaurant.destroy
      redirect_to admin_restaurants_path,
                  notice: "Restaurant '#{name}' was successfully deleted."
    end

    private

    # Find restaurant by ID
    def set_restaurant
      @restaurant = Restaurant.find(params[:id])
    end

    # Strong parameters for restaurant
    def restaurant_params
      params.require(:restaurant).permit(:name, :location)
    end
  end
end
