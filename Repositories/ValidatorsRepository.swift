//
//  ValidatorsRepository.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Foundation

class ValidatorRepository {
    private let apiClient = APIClient.shared
    
    func fetchValidators(completion: @escaping (Result<[Validator], Error>) -> Void) {
        let url = "https://api.stakewiz.com/validators"
        apiClient.get(url: url, completion: completion)
    }
}
