//
//  ViewController.swift
//  BakeryOrdering
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var quantityLabel: UILabel!
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var quantitySlider: UISlider!

    let sections = ["Cakes", "Pastries", "Beverages"]
    let items = [
        [("Chocolate Cake", 550, "In Stock"), ("Red Velvet Cake", 650, "Out of Stock")],
        [("Croissant", 90, "In Stock"), ("Muffin", 70, "In Stock")],
        [("Cappuccino", 120, "In Stock"), ("Cold Coffee", 140, "Out of Stock")]
    ]

    var price = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return sections[section]
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items[section].count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = items[indexPath.section][indexPath.row].0
        content.secondaryText = "₹\(items[indexPath.section][indexPath.row].1)"
        cell.contentConfiguration = content
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let item = items[indexPath.section][indexPath.row]
        price = item.1
        totalLabel.text = "Total: ₹\(price * Int(quantitySlider.value))"

        let alert = UIAlertController(title: item.0, message: "Price: ₹\(item.1)\nStock: \(item.2)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @IBAction func quantityChanged(_ sender: UISlider) {
        quantityLabel.text = "Quantity: \(Int(sender.value))"
        totalLabel.text = "Total: ₹\(price * Int(sender.value))"
    }
}
