//
//  ViewController.swift
//  ByteCoin
//
//  Created by Angela Yu on 11/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

var myCoinManager=CoinManager()
class ViewController: UIViewController, UIPickerViewDataSource,UIPickerViewDelegate,CoinManagerDelegate{
   
    func didUpdateCoinPrice(currency: String, coinPrice: Double) {
       DispatchQueue.main.async {
           self.currencyLabel.text=currency
           self.bitCoinLabel.text=String(format:"%.2f",coinPrice)
        }
        
    }
    
    func didFailWithError(error: any Error) {
      print("did fail found an error")
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return myCoinManager.currencyArray.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return myCoinManager.currencyArray[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        currencyLabel.text=myCoinManager.currencyArray[row]
        myCoinManager.getCoinPrice(for: currencyLabel.text!)
        
    
     
        
    }
    
 

    @IBOutlet weak var currencyPicker: UIPickerView!
    @IBOutlet weak var currencyLabel: UILabel!
    @IBOutlet weak var bitCoinLabel: UILabel!
    override func viewDidLoad() {
      
        super.viewDidLoad()
        currencyPicker.dataSource=self
        currencyPicker.delegate=self
        myCoinManager.delegate=self
        
    }
    


}

