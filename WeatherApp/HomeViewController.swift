//
//  ViewController.swift
//  WeatherApp
//
//  Created by Olanrewaju Olakunle  on 17/09/2025.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var cityTextField: UITextField!
    
    @IBOutlet weak var favouriteLabel: UILabel!
    
    @IBOutlet weak var saveFavouriteButton: UIButton!
    
    private var viewModel: WeatherViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel = WeatherViewModel(service: WeatherService())
        
        favouriteLabel.text = ""  // clear default
        
        if let favourite = UserDefaults.standard.string(forKey: "favouriteCity") {
            cityTextField.text = favourite
            favouriteLabel.text = "Favourite City: \(favourite)"
        }
        
        // Listen for text changes in the textfield
        cityTextField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        
        // Set initial button state
        updateSaveButtonState()
        
    }
    
    
    @IBAction func searchTapped(_ sender: UIButton) {
        viewModel.city = cityTextField.text ?? ""
        performSegue(withIdentifier: "showWeatherDetail", sender: nil)
    }
    
    
    @IBAction func saveFavouriteTapped(_ sender: UIButton) {
        let city = cityTextField.text ?? ""
        UserDefaults.standard.set(city, forKey: "favouriteCity")
        favouriteLabel.text = "Favourite City: \(city)"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let detailVC = segue.destination as? WeatherDetailViewController {
            detailVC.viewModel = viewModel
        }
    }
    
    @objc private func textFieldDidChange() {
        updateSaveButtonState()
    }
    
    private func updateSaveButtonState() {
        let text = cityTextField.text ?? ""
        let isValid = text.count >= 3
        saveFavouriteButton.isEnabled = isValid
        
        saveFavouriteButton.layer.cornerRadius = 8
        saveFavouriteButton.clipsToBounds = true
        
        if isValid {
            saveFavouriteButton.setTitleColor(.black, for: .normal)
            saveFavouriteButton.backgroundColor = .white
        } else {
            saveFavouriteButton.setTitleColor(.placeholderText, for: .normal)
            saveFavouriteButton.backgroundColor = .opaqueSeparator
        }
    }
    
    
}

