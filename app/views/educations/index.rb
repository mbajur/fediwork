module Views
  module Educations
    class Index < Views::Base
      include Phlex::Rails::Helpers::LinkTo
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:, educations:)
        @profile = profile
        @educations = educations
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@profile, :educations)) do
          div(class: "flex") do
            RubyUI::Heading(level: 3, class: "mb-2") { "Education" }

            div(class: "ml-auto") do
              if policy(@profile).edit?
                RubyUI::Link(href: helpers.new_profile_education_path(@profile), size: :sm, variant: :secondary) { "+" }
              end
            end
          end

          @profile.educations.each do |education|
            render Views::Educations::Row.new(education: education)
          end
        end
      end
    end
  end
end
