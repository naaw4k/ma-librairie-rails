class WishlistsController < ApplicationController
  def index
    @wishlists = Wishlist.all
  end

  def create
    @wishlist = Wishlist.new(book_id: params[:book_id])
    if @wishlist.save
      redirect_to wishlists_path, notice: "Livre ajouté à la wishlist !"
    else
      redirect_to books_path, alert: "Erreur lors de l'ajout."
    end
  end

  def destroy
    @wishlist = Wishlist.find(params[:id])
    @wishlist.destroy
    redirect_to wishlists_path, notice: "Livre retiré de la wishlist."
  end

  # --- Voici la méthode que tu voulais ajouter ---
  def transfer_to_cart
    @wishlist = Wishlist.find(params[:id])
    
    # 1. Création de l'élément dans le panier
    CartItem.create(book: @wishlist.book)
    
    # 2. Suppression de la wishlist après transfert
    @wishlist.destroy
    
    # 3. Redirection avec confirmation
    redirect_to cart_items_path, notice: "Livre transféré au panier !"
  end
end
