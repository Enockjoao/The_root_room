class AddAuthorTypeToBooks < ActiveRecord::Migration[7.1]
  def change
    add_column :books, :author_type, :string, default: 'profissional'
  end
end
