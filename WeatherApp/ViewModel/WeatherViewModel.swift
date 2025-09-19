//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Olanrewaju Olakunle  on 17/09/2025.
//

import Foundation

class WeatherViewModel {
    private let service: WeatherServiceProtocol
    
    var city: String = ""
    var weatherDescription: String = ""
    var temperature: String = ""
    
    init(service: WeatherServiceProtocol) {
        self.service = service
    }
    
    func fetchWeather(completion: @escaping () -> Void) {
        service.fetchWeather(for: city) { [weak self] result in
            switch result {
            case .success(let weather):
                self?.weatherDescription = weather.weather.first?.description ?? "No data"
                self?.temperature = "\(weather.main.temp)°C"
            case .failure:
                self?.weatherDescription = "Error fetching weather"
                self?.temperature = "-"
            }
            DispatchQueue.main.async {
                completion()
            }
        }
    }
}
