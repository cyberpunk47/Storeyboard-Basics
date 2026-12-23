//
//  ViewController.swift
//  MovieBooking  -  Screen 1: movies in a Collection View
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {

    @IBOutlet weak var collectionView: UICollectionView!

    let movies = [
        ("Avengers", "film.fill", "7:00 PM"),
        ("Inception", "moon.stars.fill", "9:30 PM"),
        ("Interstellar", "sparkles", "6:15 PM"),
        ("Jawan", "flame.fill", "8:45 PM")
    ]

    var selectedRow = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.delegate = self
        collectionView.dataSource = self
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return movies.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MovieCell", for: indexPath) as! MovieCell
        cell.movieName.text = movies[indexPath.item].0
        cell.movieImage.image = UIImage(systemName: movies[indexPath.item].1)
        return cell
    }

    // movie tap -> pehle alert
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedRow = indexPath.item

        let alert = UIAlertController(title: "Confirm Booking", message: "Book \(movies[indexPath.item].0)?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Book", style: .default) { _ in
            self.performSegue(withIdentifier: "toBooking", sender: nil)
        })
        present(alert, animated: true)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination as? BookingVC {
            vc.name2 = movies[selectedRow].0
            vc.image2 = movies[selectedRow].1
            vc.time2 = movies[selectedRow].2
        }
    }
}
