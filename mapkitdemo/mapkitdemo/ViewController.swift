//
//  ViewController.swift
//  mapkitdemo
//
//  Created by Student on 09/12/26.
//

import UIKit
import MapKit

class ViewController: UIViewController , MKMapViewDelegate{

    @IBOutlet weak var mapView: MKMapView!
    override func viewDidLoad() {
        super.viewDidLoad()
        mapView.delegate = self
        let center = CLLocationCoordinate2D(
            latitude: 31.2556, longitude: 75.8333)
        let region = MKCoordinateRegion(
            center: center,
            latitudinalMeters: 1_000,
            longitudinalMeters: 1_000
        )
        mapView.setRegion(region, animated: true)
        // Do any additional setup after loading the view.
    }


}

