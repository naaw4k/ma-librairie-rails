class CartItemsController < ApplicationController
  def index
    @cart_items = CartItem.all
  end

  def create
    @cart_item = CartItem.new(book_id: params[:book_id])
    if @cart_item.save
      redirect_to cart_items_path, notice: "Ajouté au panier."
    else
      redirect_to root_path, alert: "Erreur lors de l'ajout."
    end
  end

  def destroy
    @cart_item = CartItem.find(params[:id])
    @cart_item.destroy
    redirect_to cart_items_path, notice: "Article retiré."
  end

  def pay
    # 1. Supprimer tous les articles du panier après le paiement
    CartItem.destroy_all
    
    # 2. Rediriger vers la page de succès
    redirect_to checkout_success_cart_items_path, notice: "Paiement réussi ! Votre panier est vide."
  end

  def checkout
    @cart_items = CartItem.all
  end

  def checkout_success
    # Vue de confirmation
  end
end
