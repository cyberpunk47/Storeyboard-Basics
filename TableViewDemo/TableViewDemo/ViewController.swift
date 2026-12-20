//
//  ViewController.swift
//  TableViewDemo
//
//  Created by students on 12/11/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    let students = [
        ("Ab", "101"),
        ("Aa", "102"),
        ("Al", "103"),
        ("Ak", "104"),
        ("Ay", "105"),
        ("Az", "106"),
    ]
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }
    func tableView( _ tableView :UITableView , numberOfRowsInSection section : Int) -> Int{
        students.count
    }
    func tableView(_ tableView : UITableView , cellForRowAt indexPath : IndexPath) -> UITableViewCell{
        let cell = tableView.dequeueReusableCell(withIdentifier: "StudentCell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = students[indexPath.row].0
        content.secondaryText = "Roll No:\(students[indexPath.row].1)"
        cell.contentConfiguration = content
        return cell
        
    }
    func tableView(_ tableView: UITableView , didSelectRowAt indexPath: IndexPath){
        tableView.deselectRow(at: indexPath, animated: true)
        let student = students[indexPath.row]
        let alert = UIAlertController(title: "Student Details", message: "Name: \(student.0)\n Roll No: \(student.1)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

}

