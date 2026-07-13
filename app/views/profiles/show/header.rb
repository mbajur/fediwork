module Views
  module Profiles
    class Show::Header < Views::Base
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag
      include Phlex::Rails::Helpers::ImageTag

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile), :header) do
          div(class: "flex gap-8 items-center p-8") do
            div do
              if @profile.photo.attached?
                image_tag(@profile.photo, class: "w-25 h-25 rounded-full object-cover")
              else
                image_tag "https://placehold.net/avatar.png", class: "w-25 h-25 rounded-full object-cover"
              end
            end

            div do
              RubyUI::Heading(level: 1, class: "mb-4") { @profile.displayname }
              p(class: "text-gray-700") { [ @profile.location.presence, "#{Time.current.in_time_zone(@profile.timezone).strftime('%I:%M %p')} local time" ].compact.join(" - ") }
            end

            div(class: "ml-auto") do
              if policy(@profile).edit?
                RubyUI::Link(href: helpers.edit_header_profile_path(@profile), size: :sm, variant: :secondary) { "Edit" }
              end
            end
          end
        end
      end
    end
  end
end
