//
//  ValidatorsListPresenter.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Foundation

protocol ValidatorView: AnyObject {
    func showValidators(_ validators: [Validator])
    func showError(_ message: String)
    func showLoading()
    func hideLoading()
}


class ValidatorPresenter {
    weak var vievw: ValidatorView?
    private let interactor: ValidatorInteractor
    
    init(interactor: ValidatorInteractor) {
        self.interactor = interactor
        self.interactor.presenter = self
    }
    
    // MARK: - Input from View
    func viewDidLoad() {
        view?.showLoading()
        interactor.loadValidators()
    }
    
    // MARK: - Output to View
    func didFetchValidators(_ validators: [Validator]) {
        view?.hideLoading()
        view?.showValidators(validators)
    }
    
    func didFailWithError(_ error: Error) {
        view?.hideLoading()
        view?.showError(error.localizedDescription)
    }
}
