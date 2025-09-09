//
//  ApiClient.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Foundation

class APIClient {
    static let shared = APIClient()
    
    private init() {}
    
    func get<T: Decodable>(url: String, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: url) else { return }
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
