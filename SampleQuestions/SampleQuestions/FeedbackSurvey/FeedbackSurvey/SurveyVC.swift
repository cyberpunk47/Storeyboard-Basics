//
//  SurveyVC.swift
//  FeedbackSurvey  -  Screen 2
//

import UIKit

class SurveyVC: UIViewController {

    var name2 : String?
    var phone2 : String?

    let questions = ["Staff behaviour?", "Speed of service?", "Cleanliness?", "Value for money?", "Visit again?"]
    let options = ["Poor", "Fair", "Good", "Excellent"]     // segment titles in storyboard
    let points = [1, 2, 3, 4]

    @IBOutlet weak var q1Label: UILabel!
    @IBOutlet weak var q2Label: UILabel!
    @IBOutlet weak var q3Label: UILabel!
    @IBOutlet weak var q4Label: UILabel!
    @IBOutlet weak var q5Label: UILabel!

    @IBOutlet weak var q1Segment: UISegmentedControl!
    @IBOutlet weak var q2Segment: UISegmentedControl!
    @IBOutlet weak var q3Segment: UISegmentedControl!
    @IBOutlet weak var q4Segment: UISegmentedControl!
    @IBOutlet weak var q5Segment: UISegmentedControl!

    override func viewDidLoad() {
        super.viewDidLoad()
        q1Label.text = questions[0]
        q2Label.text = questions[1]
        q3Label.text = questions[2]
        q4Label.text = questions[3]
        q5Label.text = questions[4]
    }

    @IBAction func submitSurvey(_ sender: UIButton) {
        let total = points[q1Segment.selectedSegmentIndex] + points[q2Segment.selectedSegmentIndex] +
                    points[q3Segment.selectedSegmentIndex] + points[q4Segment.selectedSegmentIndex] +
                    points[q5Segment.selectedSegmentIndex]

        var status = "Poor"
        if total >= 16 {
            status = "Excellent"
        } else if total >= 11 {
            status = "Good"
        }

        let alert = UIAlertController(title: "Survey Result", message: "Name: \(name2 ?? "")\nPhone: \(phone2 ?? "")\nScore: \(total) / 20\nStatus: \(status)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
