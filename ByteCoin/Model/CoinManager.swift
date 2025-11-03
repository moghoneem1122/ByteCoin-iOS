
protocol CoinManagerDelegate {
func didUpdateCoinPrice(currency: String, coinPrice: Double)
    func didFailWithError(error: Error)
    
}

import Foundation

struct CoinManager {
    var delegate: CoinManagerDelegate?
    let baseURL = "https://pro-api.coinmarketcap.com/v1/cryptocurrency/quotes/latest?symbol=BTC"
    let apiKey = "ea383f65-d237-468c-8158-82fbbd713143"
    
    let currencyArray = ["AUD", "BRL","CAD","CNY","EUR","GBP","HKD","IDR","ILS","INR","JPY","MXN","NOK","NZD","PLN","RON","RUB","SEK","SGD","USD","ZAR"]
    
    
    
    
    func getCoinPrice (for currency:String){
        
        let urlString = "\(baseURL)&convert=\(currency)&CMC_PRO_API_KEY=\(apiKey)"
        
        if let url = URL(string: urlString){
            let urlsession = URLSession(configuration: .default)
            let task = urlsession.dataTask(with: url){ (data, response, error) in
                
                if error != nil{
                    self.delegate?.didFailWithError(error: error!)
                    return
                }
                if let safeData = data{
                    if let price =   self.parseJson(data: safeData,currency: currency){
                        
                        self.delegate?.didUpdateCoinPrice(currency: currency, coinPrice: price)
                        
                    }
                
                }
                
                
            }
            task.resume()  }
            
        }
        func parseJson(data: Data, currency: String) -> Double? {
            let jsonDecoder = JSONDecoder()
            do {
                let decodedData = try jsonDecoder.decode(CoinData.self, from: data)
                if let currencyData = decodedData.data.BTC.quote[currency] {
                    return currencyData.price
                } else {
                    print("Currency \(currency) not found in response")
                    return nil
                }
            } catch {
                delegate?.didFailWithError(error: error)
                return nil
            }
        }
        
    }

