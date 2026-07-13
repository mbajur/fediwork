require "ostruct"

class SkillsController < ApplicationController
  ResultChip = Struct.new(:to_combobox_display, :id)

  before_action :authenticate_user!

  # GET /skills/search_templates or /skills/search_templates.json
  def search_templates
    @skills = Skill.all
    @skills = @skills.where("lower(name) LIKE ?", "%#{params[:q].downcase}%") if params[:q].present?
    @skills = @skills.limit(10)

    render turbo_stream: helpers.async_combobox_options(@skills), value: proc { |element| element.name }
  end

  def search_chips_templates
    @skills = params[:combobox_values].split(",").map do |value|
      Skill.find_by(id: value) || ResultChip.new(value, value)
    end
    render turbo_stream: helpers.combobox_selection_chips_for(@skills)
  end
end
