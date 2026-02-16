//
//  ResultsViewController.swift
//  CurrencyConverter
//
//  Created by Sophia Thi on 2/15/26.
//

import UIKit

final class ResultsViewController: UIViewController {

    @IBOutlet private weak var usdValueLabel: UILabel!

    @IBOutlet private weak var eurRow: UIStackView!
    @IBOutlet private weak var gbpRow: UIStackView!
    @IBOutlet private weak var cnyRow: UIStackView!
    @IBOutlet private weak var cadRow: UIStackView!

    @IBOutlet private weak var eurValueLabel: UILabel!
    @IBOutlet private weak var gbpValueLabel: UILabel!
    @IBOutlet private weak var cnyValueLabel: UILabel!
    @IBOutlet private weak var cadValueLabel: UILabel!
    
    @IBAction func backTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }


    var result: ConversionResult!

    override func viewDidLoad() {
        super.viewDidLoad()

        usdValueLabel.text = String(format: "%.2f", Double(result.usd))

        // hide all first
        eurRow.isHidden = true
        gbpRow.isHidden = true
        cnyRow.isHidden = true
        cadRow.isHidden = true

        for item in result.selected {
            let formatted = String(format: "%.2f", item.amount)

            switch item.name {
            case "Euro (EUR)":
                eurValueLabel.text = formatted
                eurRow.isHidden = false
            case "British Pound (GBP)":
                gbpValueLabel.text = formatted
                gbpRow.isHidden = false
            case "Chinese Yuan (CNY)":
                cnyValueLabel.text = formatted
                cnyRow.isHidden = false
            case "Canadian Dollar (CAD)":
                cadValueLabel.text = formatted
                cadRow.isHidden = false
            default:
                break
            }
        }
    }
}

