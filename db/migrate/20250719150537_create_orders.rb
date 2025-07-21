class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.string :user_email
      t.decimal :total
      t.string :status
      t.string :stripe_payment_intent_id

      t.timestamps
    end
  end
end
