//
//  ViewController.swift
//  CabFareEstimator
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var rideLabel: UILabel!
    @IBOutlet weak var distanceLabel: UILabel!
    @IBOutlet weak var distanceSlider: UISlider!
    @IBOutlet weak var fareLabel: UILabel!

    let rates = ["Standard": 12, "Premium": 20]     // ₹ per km
    var rideType = "Standard"

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func rideChanged(_ sender: UISwitch) {
        rideType = sender.isOn ? "Premium" : "Standard"
        rideLabel.text = "Ride Type: \(rideType)"
    }

    @IBAction func distanceChanged(_ sender: UISlider) {
        distanceLabel.text = "Distance: \(Int(sender.value)) km"
    }

    @IBAction func calculateFare(_ sender: UIButton) {
        let fare = Int(distanceSlider.value) * (rates[rideType] ?? 0)
        fareLabel.text = "Estimated Fare: ₹\(fare)"
    }
}
