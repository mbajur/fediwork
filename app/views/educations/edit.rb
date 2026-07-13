module Views
  module Educations
    class Edit < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, education:)
        @profile = profile
        @education = education
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@education)) do
          RubyUI::Heading(level: 4, class: "mb-2") { "Editing education" }

          render Views::Educations::Form.new(@education)
        end
      end
    end
  end
end
