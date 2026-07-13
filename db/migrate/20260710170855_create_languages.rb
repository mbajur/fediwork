class CreateLanguages < ActiveRecord::Migration[8.1]
  def change
    create_table :languages do |t|
      t.string :code, null: false
      t.string :proficiency, null: false
      t.references :profile, null: false, foreign_key: true

      t.timestamps
    end
  end
end
