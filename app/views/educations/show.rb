module Views
  module Educations
    class Show < Components::Base
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::DOMID

      def initialize(profile:, education:)
        @profile = profile
        @education = education
      end

      def view_template(&)
        turbo_frame_tag dom_id(@education) do
          render Views::Educations::Row.new(education: @education)
        end
      end
    end
  end
end
