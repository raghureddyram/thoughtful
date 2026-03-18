module Api
  module V1
    class PackagesController < ApplicationController
      def index
        packages = Package.order(created_at: :desc)
        render json: packages
      end

      def create
        package = Package.new(package_params)

        if package.save
          render json: package, status: :created
        else
          render json: { errors: package.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def sort
        stack = PackageSorter.sort(
          sort_params[:width],
          sort_params[:height],
          sort_params[:length],
          sort_params[:mass]
        )

        render json: { stack: stack }
      end

      private

      def package_params
        params.require(:package).permit(:width, :height, :length, :mass)
      end

      def sort_params
        params.permit(:width, :height, :length, :mass).tap do |p|
          p.each { |key, value| p[key] = value.to_f }
        end
      end
    end
  end
end
