require "json"
require "http/client"

class GoldApi
  def initialize()
    @headers = HTTP::Headers {
      "Content-Type" => "application/json",
      "User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36"
    }
    uri = URI.parse("https://api.gold-api.com")
    @http_client = HTTP::Client.new(uri)
  end

  def get_symbols() : JSON::Any
    JSON.parse(
      @http_client.get("/symbols", headers: @headers).body)
  end

  def get_price(symbol : String) : JSON::Any
    JSON.parse(
      @http_client.get("/price/#{symbol}", headers: @headers).body)
  end
end
