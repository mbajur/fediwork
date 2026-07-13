module Views
  module Languages
    class Index < Views::Base
      include Phlex::Rails::Helpers::LinkTo
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, languages:)
        @profile = profile
        @languages = languages
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :languages)) do
          div(class: "flex") do
            RubyUI::Heading(level: 3, class: "mb-2") { "Languages" }

            div(class: "ml-auto") do
              if policy(@profile).edit?
                RubyUI::Link(href: helpers.new_profile_language_path(@profile), size: :sm, variant: :secondary) { "+" }
              end
            end
          end

          @profile.languages.each do |language|
            div(class: "flex flex-col gap-2") do
              render Views::Languages::Row.new(language: language)
            end
          end
        end
      end
    end
  end
end
