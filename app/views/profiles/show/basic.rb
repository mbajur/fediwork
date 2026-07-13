module Views
  module Profiles
    class Show::Basic < Views::Base
      include Phlex::Rails::Helpers::SimpleFormat
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile), :basic) do
          div(class: "flex flex-col gap-8") do
            section do
              div(class: "flex") do
                RubyUI::Heading(level: 2, class: "mb-8") { @profile.name }

                div(class: "ml-auto") do
                  if policy(@profile).edit?
                    RubyUI::Link(href: helpers.edit_profile_path(@profile), size: :sm, variant: :secondary) { "Edit" }
                  end
                end
              end

              div(class: "prose max-w-none") do
                simple_format(@profile.description, class: "text-gray-700")
              end
            end

            section do
              RubyUI::Heading(level: 3, class: "mb-4") { "Skills" }
              div(class: "") do
                @profile.skills.each do |skill|
                  RubyUI::Badge(size: :lg, class: "mr-2 mb-2") { skill.name }
                end
              end
            end
          end
        end
      end
    end
  end
end
