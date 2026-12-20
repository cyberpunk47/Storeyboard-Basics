//
//  ViewController.swift
//  CollectionViewDemo
//
//  Created by Student on 26/11/26.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDataSource {

    @IBOutlet weak var collectionView: UICollectionView!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        title = "My Faviourite App"
        collectionView.dataSource = self
    }
    let Apps: [(String, String)] = [
        ("Calculator", "calculator.fill"),
        ("Camera", "camera.fill"),
        ("Photos", "photo.fill"),
        ("Calendar", "calendar"),
        ("Clock", "clock.fill"),
        ("Maps", "map.fill"),
        ("Weather", "cloud.sun.fill"),
        ("Settings", "gearshape.fill")
    ]
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        print("Apps.count =", Apps.count)
        return Apps.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AppCell", for: indexPath) as! AppCollectionViewCell
        cell.appNameLabel.text = Apps[indexPath.item].0
        cell.appImageView.image = UIImage(systemName: Apps[indexPath.item].1)
        return cell
    }
}

