class AddLocationAndTimezoneToProfiles < ActiveRecord::Migration[8.1]
  def change
    add_column :profiles, :location, :string
    add_column :profiles, :timezone, :string
    add_column :profiles, :displayname, :string
  end
end
