json.extract! book, :id, :title, :description, :cover_image, :category, :status, :author_id, :created_at, :updated_at
json.url book_url(book, format: :json)
