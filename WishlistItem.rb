# app/models/wishlist_item.rb
class WishlistItem < ApplicationRecord
  belongs_to :user
  belongs_to :book # Ton livre doit être lié ici
end
