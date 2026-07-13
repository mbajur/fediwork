module Views
  module Experiences
    class New < Phlex::HTML
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::DOMID

      def initialize(experience:)
        @experience = experience
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@experience.profile, :experiences)) do
          RubyUI::Heading(level: 4, class: "mb-2") { "New experience" }

          render Views::Experiences::Form.new(@experience)
        end
      end
    end
  end
end
