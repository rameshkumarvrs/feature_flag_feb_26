class CreateFeatureFlags < ActiveRecord::Migration[6.1]
  def change
    create_table :feature_flags do |t|
      t.string :key
      t.boolean :enabled, null: false, default: false

      t.timestamps
    end
    add_index :feature_flags, :key, unique: true
  end
end
