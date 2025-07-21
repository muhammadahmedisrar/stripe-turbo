class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.string :stripe_product_id
      t.string :stripe_price_id
      t.boolean :active

      t.timestamps
    end
  end
end
