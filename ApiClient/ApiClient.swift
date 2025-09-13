//
//  ApiClient.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Combine
import Foundation

class APIClient {
    static let shared = APIClient()

    private init() {}

    func get<T: Decodable>(url: String) -> AnyPublisher<T, Error> {
        guard let url = URL(string: url) else {
            return Fail(error: URLError(.badURL))
                .eraseToAnyPublisher()
        }

        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: T.self, decoder: {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                return decoder
            }())
            .eraseToAnyPublisher()
    }
}
