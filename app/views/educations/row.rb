module Views
  module Educations
    class Row < Phlex::HTML
      include Phlex::Rails::Helpers::LinkTo
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(education:)
        @education = education
        @profile = @education.profile
      end

      def view_template(&)
        turbo_frame_tag(dom_id(@education)) do
          a(href: helpers.edit_profile_education_path(@profile, @education)) do
            div(class: "") { @education.school }
            div(class: "text-muted-foreground") { @education.area_of_study }
            div(class: "text-muted-foreground") { [ @education.started_year, @education.ended_year ].compact.join(" - ") }
          end
        end
      end
    end
  end
end
