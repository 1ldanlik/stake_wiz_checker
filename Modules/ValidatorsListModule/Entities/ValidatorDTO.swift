//
//  ValidatorDTO.swift
//  stake_wiz_checker
//
//  Created by Ildan on 12.09.2025.
//

import Foundation

struct ValidatorDTO: Codable {
    let identity: String
    let image: String?
    let name: String
    let activated_stake: Double?
    let commission: Double?
}
