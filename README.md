# gold_api.cr
Web-API for [gold-api.com](https://gold-api.com/) a FREE API for Gold, Silver and Bitcoin prices, both real time and historical

## Example
```cr
require "./gold_api"

gold_api = GoldApi.new
symbols = gold_api.get_symbols()
puts symbols
```
