module Views
  module Languages
    class New < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, language:)
        @profile = profile
        @language = language
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :languages)) do
          RubyUI::Heading(level: 3, class: "mb-2") { "Add Language" }

          render Views::Languages::Form.new(@language)
        end
      end
    end
  end
end
