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
        begin
        stack = PackageSorter.sort(
          sort_params[:width],
          sort_params[:height],
          sort_params[:length],
          sort_params[:mass]
        )
        rescue StandardError => e
          return render json: { error: e.message, status: 422 }, status: :unprocessable_entity
        end
        
        render json: { stack: stack }
      end

      private

      def package_params
        params.require(:package).permit(:width, :height, :length, :mass)
      end

      def sort_params
        params.permit(:width, :height, :length, :mass).tap do |p|
          missing = %i[width height length mass].select { |key| p[key].blank? }
          if missing.any?
            raise StandardError, "Missing required parameters: #{missing.join(', ')}"
          end

          non_numeric = %i[width height length mass].select { |key| !numeric?(p[key]) }
          if non_numeric.any?
            raise StandardError, "Invalid numeric value for: #{non_numeric.join(', ')}"
          end

          p.each { |key, value| p[key] = value.to_f }
        end
      end

      def numeric?(value)
        Float(value)
        true
      rescue ArgumentError, TypeError
        false
      end
    end
  end
end
