class BooksController < ApplicationController
  def index
    if params[:query].present?
      # Recherche par titre ou auteur en ignorant la casse
      @books = Book.where("title LIKE ? OR author LIKE ?", "%#{params[:query]}%", "%#{params[:query]}%")
    else
      @books = Book.all
    end
  end

  def show
    @book = Book.find(params[:id])
  end
end
