//
//  Validator.swift
//  stake_wiz_checker
//
//  Created by Ildan on 08.09.2025.
//

import Foundation

struct Validator: Codable, Identifiable {
    let id = UUID()
    let rank: Int
    let identity: String
    let vote_identity: String
    let last_vote: Int
    let root_slot: Int
    let credits: Int
    let epoch_credits: Int
    let activated_stake: Double
    let version: String
    let delinquent: Bool
    let skip_rate: Double
    let updated_at: String
    let first_epoch_with_stake: Int
    let name: String
    let keybase: String?
    let description: String?
    let website: String?
    let commission: Int
    let image: String?
    let ip_latitude: String?
    let ip_longitude: String?
    let ip_city: String?
    let ip_country: String?
    let ip_asn: String?
    let ip_org: String?
    let mod: Bool?
    let is_jito: Bool?
    let jito_commission_bps: Int?
    let vote_success: Double?
    let vote_success_score: Double?
    let skip_rate_score: Double?
    let info_score: Double?
    let commission_score: Double?
    let first_epoch_distance: Int?
    let epoch_distance_score: Double?
    let stake_weight: Double?
    let above_halt_line: Bool?
    let stake_weight_score: Double?
    let withdraw_authority_score: Double?
    let asn: String?
    let asn_concentration: Double?
    let asn_concentration_score: Double?
    let uptime: Double?
    let uptime_score: Double?
    let wiz_score: Double?
    let version_valid: Bool?
    let city_concentration: Double?
    let city_concentration_score: Double?
    let invalid_version_score: Double?
    let superminority_penalty: Double?
    let score_version: Int?
    let no_voting_override: Bool?
    let epoch: Int?
    let epoch_slot_height: Int?
    let asncity_concentration: Double?
    let asncity_concentration_score: Double?
    let stake_ratio: Double?
    let credit_ratio: Int?
    let apy_estimate: Double?
    
    enum CodingKeys: String, CodingKey {
        case rank, identity, vote_identity, last_vote, root_slot, credits, epoch_credits, activated_stake, version, delinquent, skip_rate, updated_at, first_epoch_with_stake, name, keybase, description, website, commission, image, ip_latitude, ip_longitude, ip_city, ip_country, ip_asn, ip_org, mod, is_jito, jito_commission_bps, vote_success, vote_success_score, skip_rate_score, info_score, commission_score, first_epoch_distance, epoch_distance_score, stake_weight, above_halt_line, stake_weight_score, withdraw_authority_score, asn, asn_concentration, asn_concentration_score, uptime, uptime_score, wiz_score, version_valid, city_concentration, city_concentration_score, invalid_version_score, superminority_penalty, score_version, no_voting_override, epoch, epoch_slot_height, asncity_concentration, asncity_concentration_score, stake_ratio, credit_ratio, apy_estimate
    }
}
