class AddShopifyFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :shopify_domain, :string
    add_column :users, :shopify_token, :string
  end
end
