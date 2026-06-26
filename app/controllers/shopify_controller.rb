class ShopifyController < ApplicationController
  def connect
    shop = params[:shop].gsub('https://', '').gsub('http://', '').strip   #gsub matlab agar koi link da tu link hata do # strip matlab spaces hata do

    shop = "#{shop}.myshopify.com" unless shop.include?('.myshopify.com')

    current_user.update(
      shopify_domain: shop,  # shopify_domain column mein shop save karo
      shopify_token: params[:token]   # shopify_token column mein token save karo
    )

    redirect_to authenticated_root_path, notice: "Shopify connected successfully!"
  end
end