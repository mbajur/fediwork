module Views
  module Experiences
    class Row < Views::Base
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::ButtonTo
      include Phlex::Rails::Helpers::SimpleFormat

      def initialize(experience:)
        @experience = experience
        @profile = @experience.profile
      end

      def view_template(&)
        turbo_frame_tag dom_id(@experience), class: "mb-8" do
          div(class: "flex") do
            RubyUI::Heading(level: 3, class: "mb-2") { @experience.title }

            div(class: "ml-auto flex gap-2") do
              if policy(@profile).edit?
                RubyUI::Link(href: helpers.edit_profile_experience_path(@profile, @experience), size: :sm, variant: :secondary) { "Edit" }
                button_to(helpers.profile_experience_path(@profile, @experience), method: :delete, size: :sm, variant: :secondary, class: "whitespace-nowrap inline-flex items-center justify-center rounded-md font-medium transition-colors disabled:pointer-events-none disabled:opacity-50 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring aria-disabled:pointer-events-none aria-disabled:opacity-50 aria-disabled:cursor-not-allowed px-3 py-1.5 h-8 text-xs bg-secondary text-secondary-foreground hover:bg-opacity-80") { "Remove" }
              end
            end
          end

          div(class: "text-muted-foreground capitalize") { @experience.organisation + " • " + @experience.employment_type }
          div(class: "text-muted-foreground") { [ month_name(@experience.started_month), @experience.started_year ].compact.join(" ") }
          div(class: "text-muted-foreground capitalize") { @experience.location + " • " + @experience.location_type if @experience.location.present? && @experience.location_type.present? }
          div(class: "prose max-w-none mt-4") do
            simple_format(@experience.description, class: "text-gray-700")
          end
        end
      end

      private

      def month_name(month)
        return if month.blank?

        Date::MONTHNAMES[month]
      end
    end
  end
end
