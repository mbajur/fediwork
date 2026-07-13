class CreateExperiences < ActiveRecord::Migration[8.1]
  def change
    create_table :experiences do |t|
      t.string :title, null: false
      t.string :employment_type, null: false
      t.string :organisation, null: false
      t.boolean :current, default: false
      t.integer :started_month
      t.integer :started_year
      t.string :location
      t.string :location_type
      t.text :description
      t.references :profile, null: false, foreign_key: { to_table: :profiles }

      t.timestamps
    end
  end
end
