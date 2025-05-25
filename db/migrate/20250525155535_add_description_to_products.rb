class AddDescriptionToProduct < ActiveRecord::Migration[8.0]
  def change
    add_column :product, :description, :text
  end
end
