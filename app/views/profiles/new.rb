module Views
  module Profiles
    class New < Phlex::HTML
      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        Components::PageWrap() do
          RubyUI::Heading(level: 1, class: "mb-4") { "New Profile" }
          br
          render Views::Profiles::Forms::New.new(@profile)
        end
      end
    end
  end
end
