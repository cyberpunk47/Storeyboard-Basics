//
//  BookingVC.swift
//  MovieBooking  -  Screen 2: booking details
//

import UIKit

class BookingVC: UIViewController {

    var name2 : String?
    var image2 : String?
    var time2 : String?

    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var timeLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        movieImage.image = UIImage(systemName: image2 ?? "film")
        nameLabel.text = "Movie: \(name2 ?? "")"
        timeLabel.text = "Show: \(time2 ?? "")"
    }
}
