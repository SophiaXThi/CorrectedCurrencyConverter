//
//  InputViewController.swift
//  CurrencyConverter
//
//  Created by Sophia Thi on 2/15/26.
//

import UIKit

final class InputViewController: UIViewController {

    @IBOutlet private weak var usdTextField: UITextField!
    @IBOutlet private weak var errorLabel: UILabel!

    @IBOutlet private weak var eurSwitch: UISwitch!
    @IBOutlet private weak var gbpSwitch: UISwitch!
    @IBOutlet private weak var cnySwitch: UISwitch!
    @IBOutlet private weak var cadSwitch: UISwitch!

    private let converter = CurrencyConverter()
    private var pendingResult: ConversionResult?

    override func viewDidLoad() {
        super.viewDidLoad()
        usdTextField.keyboardType = .numberPad
        errorLabel.text = ""
    }

    @IBAction private func convertTapped(_ sender: UIButton) {
        errorLabel.text = ""

        let raw = (usdTextField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        guard !raw.isEmpty else {
            errorLabel.text = "Please enter an amount in USD."
            return
        }

        guard let usd = Int(raw), usd >= 0 else {
            errorLabel.text = "Invalid input. Enter a positive integer only."
            return
        }

        // Must match CurrencyConverter.rates order: EUR, GBP, CNY, CAD
        // Learned this the hard way. 
        let switches = [
            eurSwitch.isOn,
            gbpSwitch.isOn,
            cnySwitch.isOn,
            cadSwitch.isOn
        ]

        if switches.allSatisfy({ $0 == false }) {
            errorLabel.text = "Select at least one currency."
            return
        }

        pendingResult = converter.convert(usd: usd, switches: switches)
        performSegue(withIdentifier: "showResults", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "showResults",
              let result = pendingResult else { return }

        if let dest = segue.destination as? ResultsViewController {
            dest.result = result
        } else if let nav = segue.destination as? UINavigationController,
                  let dest = nav.topViewController as? ResultsViewController {
            dest.result = result
        }
    }

}
