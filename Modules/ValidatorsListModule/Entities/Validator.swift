//
//  Validator.swift
//  stake_wiz_checker
//
//  Created by Ildan on 12.09.2025.
//

import Foundation

struct Validator: Identifiable {
    var id: String { identity }
    let identity: String
    let image: String?
    let name: String
    let activatedStake: Double
    let commission: Double

    var commissionText: String { "\(commission)%" }
}
