require "net/http"
require "json"
class ProductsController < ApplicationController
  def index
    if current_user.shopify_token.present?
      fetch_and_save_products
    end
    @products = Product.all.order(created_at: :desc) #created_at::desc ju pehlay hu naya @products instance variable ju views ko data da ga 
  end
  private 
  def fetch_and_save_products
    shop_domain = current_user.shopify_domain
    access_token = current_user.shopify_token
    uri = URI("https://#{shop_domain}/admin/api/2025-01/products.json") #URI libaray hai 
    request = Net::HTTP::Get.new(uri) #Net::HTTP::Get libraary hai .new nayi usko uri variable karo 
    request["X-Shopify-Access-Token"] = access_token #request mein token daalo taake Shopify pehchane
    
    begin
      response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http| # use_ssl: true https connection ke liye SSL zaroori hai
        http.request(request) # Shopify se secure connection banao, request bhejo, aur jo jawab aaye woh response mein store karo
      end
      data = JSON.parse(response.body)  # parse sa ju bhi json data shopify na bheja tha ushay object mai change karay ga
      return unless data["products"] #agar shopify na products nhi bhejay tu yahein code ruk do
      data["products"].each do |product| # variable block |product| naya json record
        Product.find_or_create_by(shopify_id: product["id"]) do |p| #find_or_create_by product duplicate nhi banein ga
                                                         #|p| database ka product record
          p.title = product["title"]
          p.description = product["body_html"]
          p.price = product.dig("variants", 0, "price") # dig sa ya huga ka agar variant nil hai nil return no error
          p.image = product["image"]["src"] if product["image"]
        end
      end
    rescue => e
      Rails.logger.error "Shopify API Error: #{e.message}" # agar koi error aaye tu log mein save karo
    end
  end
end