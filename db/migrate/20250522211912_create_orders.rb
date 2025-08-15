class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :user, foreign_key: true  # Esto crea user_id y la FK
      t.string :customer_name
      t.decimal :total
      t.string :status

      t.timestamps
    end
  end
end
