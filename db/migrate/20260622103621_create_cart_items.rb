class CreateCartItems < ActiveRecord::Migration[8.1]
  def change
    create_table :cart_items do |t|
      t.references :book, null: false, foreign_key: true

      t.timestamps
    end
  end
end
