//
//  ViewController.swift
//  FeedbackSurvey  -  Screen 1
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!

    @IBOutlet weak var phoneTextField: UITextField!     // Keyboard Type = Number Pad (storyboard)

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func startSurvey(_ sender: UIButton) {
        performSegue(withIdentifier: "toSurvey", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination as? SurveyVC {
            vc.name2 = nameTextField.text
            vc.phone2 = phoneTextField.text
        }
    }
}
