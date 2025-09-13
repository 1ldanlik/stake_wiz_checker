//
//  ValidatorsRepository.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Combine

class ValidatorRepository {
    private let apiClient = APIClient.shared

    func fetchValidators() -> AnyPublisher<[Validator], Error> {
        apiClient.get(url: "https://api.stakewiz.com/validators")
            .map { [weak self] (dtos: [ValidatorDTO]) in
                dtos.map { self?.mapDTOToDomain($0) ?? Validator(
                    identity: "",
                    image: "",
                    name: "",
                    activatedStake: 0,
                    commission: 0
                ) }
            }.eraseToAnyPublisher()
    }

    private func mapDTOToDomain(_ dto: ValidatorDTO) -> Validator {
        Validator(identity: dto.identity, image: dto.image,
                  name: dto.name,
                  activatedStake: dto.activated_stake ?? 0, commission: dto.commission ?? 0)
    }
}
