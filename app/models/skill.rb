class Skill < ApplicationRecord
  def to_combobox_display
    name
  end
end
