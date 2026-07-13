module Views
  module Languages
    class Edit < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, language:)
        @profile = profile
        @language = language
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@language)) do
          RubyUI::Heading(level: 4, class: "mb-2") { "Editing language" }
          render Views::Languages::Form.new(@language)
        end
      end
    end
  end
end
