module Api
  module V1
    class PropertiesController < ApplicationController
      cache_defaults expires_in: 30.minutes

      cache_action :index,
        allowed_params: %i[page status min_price max_price bedrooms],
        deps_extractor: ->(params) {
          { "properties" => Muninn.current_scope_id }
        }

      cache_action :show,
        mode: "entity",
        deps_extractor: ->(params) {
          { "properties" => params[:id] }
        }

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

      def update_price
        property = Property.find(params[:id])
        property.update!(price: params[:price], status: params[:status] || property.status)

        render json: { data: PropertySerializer.detail(property) }
      end
    end
  end
end
