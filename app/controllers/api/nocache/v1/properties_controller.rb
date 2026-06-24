module Api
  module Nocache
    module V1
      class PropertiesController < ApplicationController
        def index
          properties = Property.available
            .by_status(params[:status])
            .by_min_price(params[:min_price])
            .by_max_price(params[:max_price])
            .by_bedrooms(params[:bedrooms])
            .page(params[:page] || 1)
            .per(350)

          render json: {
            data: PropertySerializer.list(properties),
            meta: {
              total: properties.total_count,
              page: properties.current_page,
              per_page: 350
            }
          }
        end

        def show
          property = Property.find(params[:id])

          render json: { data: PropertySerializer.detail(property) }
        end
      end
    end
  end
end
