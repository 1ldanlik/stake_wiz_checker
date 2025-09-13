//
//  ValidatorsListPresenter.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import SwiftUI
import Combine
import Kingfisher

// MARK: - Presenter
class ValidatorsListPresenter: ObservableObject {
    @Published var validators: [Validator] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let interactor: ValidatorsListInteractor
    private var cancellables = Set<AnyCancellable>()
    
    init(interactor: ValidatorsListInteractor = ValidatorsListInteractor()) {
        self.interactor = interactor
        loadValidators()
    }
    
    func loadValidators() {
        isLoading = true
        errorMessage = nil
        
        interactor.loadValidators()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case let .failure(error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] validators in
                self?.validators = validators
            }
            .store(in: &cancellables)
    }
}
