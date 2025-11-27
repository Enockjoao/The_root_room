class CreateMysteries < ActiveRecord::Migration[8.1]
  def change
    create_table :mysteries do |t|
      t.string :title
      t.text :description
      t.string :difficulty_level
      t.references :book, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
