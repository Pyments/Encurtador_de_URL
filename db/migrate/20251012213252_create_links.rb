class CreateLinks < ActiveRecord::Migration[7.0]
  def change
    create_table :links do |t|
      t.string :original_url, null: false
      t.string :short_code, null: false
      t.integer :clicks, default: 0
      t.references :user, null: false, foreign_index: true

      t.timestamps
    end

    add_index :links, :short_code, unique: true
  end
end
