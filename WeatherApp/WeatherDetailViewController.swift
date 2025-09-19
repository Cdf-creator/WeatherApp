//
//  WeatherDetailViewController.swift
//  WeatherApp
//
//  Created by Olanrewaju Olakunle  on 18/09/2025.
//

import UIKit

class WeatherDetailViewController: UIViewController {
    
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    var viewModel: WeatherViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Hide labels initially
        descriptionLabel.isHidden = true
        temperatureLabel.isHidden = true
        
        // Start spinner
        activityIndicator.startAnimating()
        
        // Fetch weather
        viewModel.fetchWeather {
            // Stop spinner
            self.activityIndicator.stopAnimating()
            
            // Show labels
            self.descriptionLabel.isHidden = false
            self.temperatureLabel.isHidden = false
            
            // Update UI
            self.descriptionLabel.text = self.viewModel.weatherDescription
            self.temperatureLabel.text = self.viewModel.temperature
            print("descriptionLabel: \(self.viewModel.weatherDescription)")
            print("temperatureLabel: \(self.viewModel.temperature)")
        }
    }
    
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
