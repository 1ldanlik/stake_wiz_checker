//
//  ValidatorsListView.swift
//  stake_wiz_checker
//
//  Created
//  by
//  Ildan
//  on 08.09.2025.
//

import SwiftUI

struct ValidatorsListView: View {
    @StateObject private var presenter = ValidatorsListPresenter()

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]

    var body: some View {
        NavigationView {
            Group {
                if presenter
                    .isLoading
                {
                    ProgressView("Загрузка...")
                } else if let error =
                    presenter
                        .errorMessage
                {
                    VStack(spacing: 16) {
                        Text("Ошибка: \(error)")
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                        Button("Повторить") {
                            presenter
                                .loadValidators()
                        }
                    }
                    .padding(
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(presenter.validators) { validator in
                                ValidatorCardView(validator: validator)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Валидаторы")
        }
    }
}
