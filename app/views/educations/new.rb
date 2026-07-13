module Views
  module Educations
    class New < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, education:)
        @profile = profile
        @education = education
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :educations)) do
          RubyUI::Heading(level: 3, class: "mb-2") { "Add Education" }

          render Views::Educations::Form.new(@education)
        end
      end
    end
  end
end
