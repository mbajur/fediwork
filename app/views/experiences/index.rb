module Views
  module Experiences
    class Index < Views::Base
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, experiences:)
        @profile = profile
        @experiences = experiences
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :experiences)) do
          div(class: "flex") do
            RubyUI::Heading(level: 2, class: "mb-8") { "Employment history" }

            div(class: "ml-auto") do
              if policy(@profile).edit?
                RubyUI::Link(href: helpers.new_profile_experience_path(@profile), size: :sm, variant: :secondary) { "+ Add" }
              end
            end
          end

          div(class: "flex flex-col gap-4") do
            @experiences.each do |experience|
              render Views::Experiences::Row.new(experience: experience)
            end
          end
        end
      end
    end
  end
end
