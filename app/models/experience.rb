class Experience < ApplicationRecord
  belongs_to :profile

  enum :employment_type, { full_time: :full_time, part_time: :part_time, self_employed: :self_employed, freelance: :freelance, contract: :contract, internship: :internship, apprenticeship: :apprenticeship, seasonal: :seasonal }
  enum :location_type, { onsite: :onsite, remote: :remote, hybrid: :hybrid }

  validates :title, presence: true
end
