module Views
  module Profiles
    class Index < Phlex::HTML
      include Phlex::Rails::Helpers::SimpleFormat

      def initialize(profiles:)
        @profiles = profiles
      end

      def view_template(&)
        Components::PageWrap() do
          RubyUI::Heading(level: 1, class: "mb-4") { "Your profiles" }
          RubyUI::Text(as: "p", size: "5", weight: "muted", class: "mb-8") do
            "Profiles let you tailor your CV to different careers and audiences. Create a separate profile for each professional identity - whether you're a software developer, photographer, consultant, teacher, or anything else. Each profile stores its own experience, skills, projects, and personal details, making it easy to build focused, relevant CVs for every opportunity."
          end

          div(class: "grid grid-cols-3 gap-4") do
            @profiles.each do |profile|
              RubyUI::Card(class: "w-96 col-span-1") do
                RubyUI::CardHeader() do
                  RubyUI::CardTitle { profile.name }
                end

                RubyUI::CardContent(class: "text-muted-foreground") do
                  simple_format(profile.description&.truncate(100) || "&ndash;")
                end

                RubyUI::CardFooter(class: "flex justify-end gap-x-2") do
                  RubyUI::Link(href: helpers.profile_path(profile), variant: :outline) { "See profile" }
                end
              end
            end
          end
        end
      end
    end
  end
end
