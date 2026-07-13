module Views
  module Profiles
    class Edit < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile)) do
          render Views::Profiles::Forms::Basic.new(@profile)
        end
      end
    end
  end
end
