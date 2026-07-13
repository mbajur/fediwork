module Views
  module Profiles
    class Show < Views::Base
      include Phlex::Rails::Helpers::SimpleFormat
      include Phlex::Rails::Helpers::ImageTag
      include Phlex::Rails::Helpers::ButtonTo
      include Phlex::Rails::Helpers::DOMID
      include Phlex::Rails::Helpers::TurboFrameTag

      def initialize(profile:)
        @profile = profile
      end

      def view_template(&)
        div(class: "container max-w-7xl mx-auto p-4") do
          div(class: "border-1 rounded-md") do
            div(class: "border-b-1") do
              render Views::Profiles::Show::Header.new(profile: @profile)
            end

            div(class: "grid grid-cols-12 gap-4") do
              div(class: "col-span-12 md:col-span-4 p-8 border-r-1 flex flex-col gap-8") do
                # section do
                #   RubyUI::Heading(level: 3, class: "mb-2") { "Hours per week" }
                #   div(class: "") { "As Needed - Open to Offers" }
                #   div(class: "text-muted-foreground") { "Open to contract to hire" }
                # end

                section do
                  render Views::Languages::Index.new(profile: @profile, languages: @profile.languages)
                end

                section do
                  render Views::Educations::Index.new(profile: @profile, educations: @profile.educations)
                end
              end

              div(class: "col-span-12 md:col-span-8 p-8") do
                render Views::Profiles::Show::Basic.new(profile: @profile)
              end
            end

            div(class: "border-t-1 p-8") do
              render Views::Experiences::Index.new(profile: @profile, experiences: @profile.experiences)
            end
          end
        end
      end
    end
  end
end
