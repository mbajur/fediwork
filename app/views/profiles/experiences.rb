module Views
  module Profiles
    class Experiences < Phlex::HTML
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :experiences)) do
          div(class: "flex") do
            RubyUI::Heading(level: 2, class: "mb-8") { "Employment history" }
            div(class: "ml-auto") do
              RubyUI::Link(href: helpers.new_profile_experience_path(@profile), size: :sm, variant: :secondary) { "+ Add" }
            end
          end

          div do
            @profile.experiences.each do |experience|
              render Views::Experiences::Row.new(experience: experience)
            end
          end
        end
      end
    end
  end
end
