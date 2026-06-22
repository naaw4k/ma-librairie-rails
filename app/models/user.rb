class User < ApplicationRecord
  has_many :wishlists
  has_many :cart_items
end
