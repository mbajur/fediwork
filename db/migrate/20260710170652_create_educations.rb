class CreateEducations < ActiveRecord::Migration[8.1]
  def change
    create_table :educations do |t|
      t.string :school, null: false
      t.integer :started_year
      t.integer :ended_year
      t.string :area_of_study
      t.text :description
      t.references :profile, null: false, foreign_key: { to_table: :profiles }

      t.timestamps
    end
  end
end
