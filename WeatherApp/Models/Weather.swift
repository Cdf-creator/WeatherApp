//
//  Weather.swift
//  WeatherApp
//
//  Created by Olanrewaju Olakunle  on 17/09/2025.
//

import Foundation

struct Weather: Decodable {
    let main: Main
    let weather: [WeatherDescription]
    
    struct Main: Decodable {
        let temp: Double
    }
    
    struct WeatherDescription: Decodable {
        let description: String
    }
}
