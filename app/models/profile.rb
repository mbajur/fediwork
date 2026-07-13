class Profile < ApplicationRecord
  belongs_to :user
  has_many :experiences, dependent: :destroy
  has_many :educations, dependent: :destroy
  has_many :languages, dependent: :destroy
  has_many :profile_skills, dependent: :destroy
  has_many :skills, through: :profile_skills

  validates :displayname, presence: true
  validates :timezone, presence: true

  has_one_attached :photo

  before_validation :generate_slug, on: :create
  before_validation :generate_displayname, on: :create
  before_validation :generate_timezone, on: :create

  # The skills combobox is in free-text mode, so `skill_ids` can contain a mix
  # of existing skill ids and plain typed names for skills that don't exist yet.
  def skill_ids=(ids)
    resolved_ids = Array(ids).compact_blank.map do |id|
      Skill.find_by(id: id)&.id || Skill.find_or_create_by!(name: id).id
    end

    super(resolved_ids)
  end

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug = SecureRandom.hex(9) if slug.blank?
  end

  def generate_displayname
    self.displayname ||= "John Doe"
  end

  def generate_timezone
    self.timezone ||= "UTC"
  end
end
