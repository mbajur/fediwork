module Views
  module Profiles
    module Forms
      class Basic < Components::Form
        def view_template(&)
          div(class: "flex flex-col gap-4") do
            form_group do
              Field(:name).label
              Field(:name).text(class: "flex h-9 w-full rounded-md border bg-background px-3 py-1 text-sm shadow-xs transition-[color,box-shadow] border-border ring-0 ring-ring/0 placeholder:text-muted-foreground disabled:cursor-not-allowed disabled:opacity-50 file:border-0 file:bg-transparent file:text-sm file:font-medium aria-disabled:cursor-not-allowed aria-disabled:opacity-50 aria-disabled:pointer-events-none focus-visible:outline-none focus-visible:ring-ring/50 focus-visible:ring-2 focus-visible:border-ring focus-visible:shadow-sm")
            end

            form_group do
              Field(:description).label
              Field(:description).textarea(rows: 12, class: "flex w-full rounded-md border bg-background px-3 py-1 text-sm shadow-sm transition-colors border-border placeholder:text-muted-foreground disabled:cursor-not-allowed disabled:opacity-50 file:border-0 file:bg-transparent file:text-sm file:font-medium focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring aria-disabled:cursor-not-allowed aria-disabled:opacity-50 aria-disabled:pointer-events-none")
            end

            form_group do
              Field(:skills).label
              raw helpers.combobox_tag "profile[skill_ids]",
                search_templates_skills_path,
                multiselect_chip_src: search_chips_templates_skills_path,
                multiple: true,
                name_when_new: "profile[skill_ids]",
                placeholder: "Search skills or type to add a new one",
                class: "w-full",
                value: @model.skill_ids.join(",")
            end

            div(class: "flex gap-2") do
              submit(class: "flex-1 whitespace-nowrap inline-flex items-center justify-center rounded-md font-medium transition-colors disabled:pointer-events-none disabled:opacity-50 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring aria-disabled:pointer-events-none aria-disabled:opacity-50 aria-disabled:cursor-not-allowed px-4 py-2 h-9 text-sm bg-primary text-primary-foreground shadow hover:bg-primary/90")
              Link(href: helpers.profile_path(@model), variant: :secondary, class: "flex-1") { "Cancel" }
            end
          end
        end
      end
    end
  end
end
