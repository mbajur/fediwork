module Views
  module Profiles
    class EditBasic < Phlex::HTML
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::DOMID

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile), :basic) do
          render Views::Profiles::Forms::Basic.new(@profile)
        end
      end
    end
  end
end
