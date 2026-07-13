module Views
  module Languages
    class Row < Components::Base
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::DOMID

      def initialize(language:)
        @language = language
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@language)) do
          a(href: helpers.edit_profile_language_path(@language.profile, @language), class: "") { "#{@language.code}: #{@language.proficiency}" }
        end
      end
    end
  end
end
