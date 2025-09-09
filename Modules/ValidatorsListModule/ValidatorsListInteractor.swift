//
//  ValidatorsListInteractor.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Foundation

class ValidatorInteractor {
    private let repository = ValidatorRepository()
    var presenter: ValidatorPresenter?
    
    func loadValidators() {
        repository.fetchValidators { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let validators):
                    self?.presenter?.didFetchValidators(validators)
                case .failure(let error):
                    self?.presenter?.didFailWithError(error)
                }
            }
        }
    }
}
