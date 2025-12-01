class SalesController < ApplicationController
  def index
    @books = Book.page(params[:page]).per(12)
  end
end
