module Views
  module Languages
    class Show < Components::Base
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::DOMID

      def initialize(profile:, language:)
        @profile = profile
        @language = language
      end

      def view_template(&)
        turbo_frame_tag dom_id(@language) do
          render Views::Languages::Row.new(language: @language)
        end
      end
    end
  end
end
