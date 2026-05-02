# frozen_string_literal: true

module Admin
  # Admin Tables Controller - CRUD for tables (nested under restaurants)
  class TablesController < ApplicationController
    before_action :require_admin!
    before_action :set_restaurant
    before_action :set_table, only: [:edit, :update, :destroy]

    # GET /admin/restaurants/:restaurant_id/tables/new
    def new
      @table = @restaurant.tables.build
    end

    # POST /admin/restaurants/:restaurant_id/tables
    def create
      @table = @restaurant.tables.build(table_params)
      if @table.save
        redirect_to admin_restaurant_path(@restaurant),
                    notice: "Table ##{@table.table_number} was successfully added."
      else
        render :new, status: :unprocessable_entity
      end
    end

    # GET /admin/restaurants/:restaurant_id/tables/:id/edit
    def edit
    end

    # PATCH/PUT /admin/restaurants/:restaurant_id/tables/:id
    def update
      if @table.update(table_params)
        redirect_to admin_restaurant_path(@restaurant),
                    notice: "Table ##{@table.table_number} was successfully updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    # DELETE /admin/restaurants/:restaurant_id/tables/:id
    def destroy
      table_num = @table.table_number
      @table.destroy
      redirect_to admin_restaurant_path(@restaurant),
                  notice: "Table ##{table_num} was successfully deleted."
    end

    private

    def set_restaurant
      @restaurant = Restaurant.find(params[:restaurant_id])
    end

    def set_table
      @table = @restaurant.tables.find(params[:id])
    end

    def table_params
      params.require(:table).permit(:table_number, :capacity)
    end
  end
end
