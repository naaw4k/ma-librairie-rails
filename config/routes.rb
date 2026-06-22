Rails.application.routes.draw do
  root "books#index"
  
  resources :books
  
resources :cart_items, except: [:show] do
  collection do
    get :checkout
    match :pay, via: [:get, :post] # Autorise les deux méthodes
    get :checkout_success
  end
end  
  # Déclaration unique pour wishlists
  resources :wishlists do
    member do
      post :transfer_to_cart
    end
  end
end
