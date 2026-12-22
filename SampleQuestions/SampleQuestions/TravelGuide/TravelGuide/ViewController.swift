//
//  ViewController.swift
//  TravelGuide  -  Screen 1
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var categorySegment: UISegmentedControl!
    @IBOutlet weak var tableView: UITableView!

    var selectedRow = 0

    let places = [
        [("Baga Beach", "Goa", "Famous for water sports, beach shacks and nightlife."),
         ("Radhanagar Beach", "Andaman", "White sand, clear blue water and great sunsets.")],
        [("Manali", "Himachal Pradesh", "Snow mountains, trekking, paragliding and skiing."),
         ("Munnar", "Kerala", "Green tea gardens in the Western Ghats.")],
        [("Taj Mahal", "Agra", "White marble tomb built by Shah Jahan for Mumtaz Mahal."),
         ("Hampi", "Karnataka", "Ruins of the Vijayanagara Empire and old temples.")]
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    @IBAction func categoryChanged(_ sender: UISegmentedControl) {
        tableView.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return places[categorySegment.selectedSegmentIndex].count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PlaceCell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = places[categorySegment.selectedSegmentIndex][indexPath.row].0
        content.secondaryText = places[categorySegment.selectedSegmentIndex][indexPath.row].1
        cell.contentConfiguration = content
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedRow = indexPath.row
        performSegue(withIdentifier: "toDetail", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination as? DetailVC {
            let place = places[categorySegment.selectedSegmentIndex][selectedRow]
            vc.title2 = place.0
            vc.location2 = place.1
            vc.desc2 = place.2
        }
    }
}
