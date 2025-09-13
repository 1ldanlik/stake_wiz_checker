//
//  ValidatorsListInteractor.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Combine

class ValidatorsListInteractor {
    private let repository = ValidatorRepository()

    func loadValidators() -> AnyPublisher<[Validator], Error> {
        repository.fetchValidators()
    }
}
