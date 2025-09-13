//
//  ValidatorsViewProtocol.swift
//  stake_wiz_checker
//
//  Created by Ildan on 10.09.2025.
//

import Foundation

protocol ValidatorsViewProtocol: AnyObject {
    func showValidators(_ validators: [Validator])
    func showError(_ message: String)
    func showLoading()
    func hideLoading()
}
