//
//  ValidatorCardView.swift
//  stake_wiz_checker
//
//  Created by Ildan on 14.09.2025.
//

import Kingfisher
import SwiftUI

struct ValidatorCardView: View {
    let validator: Validator

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            let url = URL(string: validator.image ?? "https://via.placeholder.com/200")

            KFImage(url)
                .resizable()
                .scaledToFit()
                .frame(height: 150)
                .cornerRadius(10)
                .shadow(radius: 3)
                .cornerRadius(20)

            Text(validator.name)
                .font(.headline)
                .lineLimit(1)

            Text("Комиссия: \(validator.commissionText)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
    }
}

#Preview {
    ValidatorsListView(
    )
}
