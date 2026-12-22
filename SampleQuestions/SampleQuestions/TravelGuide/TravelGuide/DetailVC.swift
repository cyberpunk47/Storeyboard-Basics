//
//  DetailVC.swift
//  TravelGuide  -  Screen 2
//

import UIKit

class DetailVC: UIViewController {

    var title2 : String?
    var location2 : String?
    var desc2 : String?

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var descLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        titleLabel.text = title2
        locationLabel.text = location2
        descLabel.text = desc2
    }
}
