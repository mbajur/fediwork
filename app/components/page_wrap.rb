module Components
  class PageWrap < Phlex::HTML
    def view_template(&)
      div(class: "container max-w-7xl mx-auto p-4") do
        div(class: "border-1 rounded-md p-8") do
          yield
        end
      end
    end
  end
end
