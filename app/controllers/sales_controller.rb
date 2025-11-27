class SalesController < ApplicationController
  def index
    @books = Book.includes(:author).page(params[:page]).per(12)
  end
end
