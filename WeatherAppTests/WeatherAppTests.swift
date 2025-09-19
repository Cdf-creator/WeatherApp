//
//  WeatherAppTests.swift
//  WeatherAppTests
//
//  Created by Olanrewaju Olakunle  on 17/09/2025.
//

import Testing
@testable import WeatherApp
import XCTest

/*struct WeatherAppTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    }

}*/

class WeatherViewModelTests: XCTestCase {
    class MockWeatherService: WeatherServiceProtocol {
        func fetchWeather(for city: String, completion: @escaping (Result<Weather, Error>) -> Void) {
            let sample = Weather(main: .init(temp: 20.0),
                                 weather: [.init(description: "Clear sky")])
            completion(.success(sample))
        }
    }
    
    func testWeatherFetch() {
        let vm = WeatherViewModel(service: MockWeatherService())
        vm.city = "London"
        
        let expectation = XCTestExpectation(description: "Fetch weather")
        
        vm.fetchWeather {
            XCTAssertEqual(vm.weatherDescription, "Clear sky")
            XCTAssertEqual(vm.temperature, "20.0°C")
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 2.0)
    }
}
