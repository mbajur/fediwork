class CreateProfileSkills < ActiveRecord::Migration[8.1]
  def change
    create_table :profile_skills do |t|
      t.references :profile, null: false, foreign_key: { to_table: :profiles }
      t.references :skill, null: false, foreign_key: { to_table: :skills }

      t.timestamps
    end
  end
end
