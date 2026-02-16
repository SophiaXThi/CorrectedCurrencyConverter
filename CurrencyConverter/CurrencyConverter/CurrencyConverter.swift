//
//  CurrencyConverter.swift
//  CurrencyConverter
//
//  Created by Sophia Thi on 2/15/26.
//

import Foundation

struct CurrencyAmount {
    let name: String
    let amount: Double
}

struct ConversionResult {
    let usd: Int
    let selected: [CurrencyAmount]
}

struct CurrencyConverter {

    // Example rates (USD -> target)
    // Checked the exchange rate as of today
    private let rates: [(name: String, rate: Double)] = [
        ("Euro (EUR)", 0.8427),
        ("British Pound (GBP)", 0.7327),
        ("Chinese Yuan (CNY)", 6.9086),
        ("Canadian Dollar (CAD)", 1.3624)
    ]

    func convert(usd: Int, switches: [Bool]) -> ConversionResult {
        var selectedAmounts: [CurrencyAmount] = []

        for (index, isOn) in switches.enumerated() {
            guard isOn, index < rates.count else { continue }
            let info = rates[index]
            let converted = Double(usd) * info.rate
            selectedAmounts.append(CurrencyAmount(name: info.name, amount: converted))
        }

        return ConversionResult(usd: usd, selected: selectedAmounts)
    }
}
