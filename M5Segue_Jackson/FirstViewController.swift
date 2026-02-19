//
//  ViewController.swift
//  M5Segue_Jackson
//
//  Created by Jackson, Hunter B. on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {

    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var nameField: UITextField!
    
    @IBAction func actionSegue(_ sender: Any) {
        statusLabel.text = "Action Segue Triggered"
        //Alert
        guard let name = nameField.text, !name.isEmpty else{
            let alert = UIAlertController(title:"Hold On", message: "Please enter naeme", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
        
    }
    @IBAction func manualSegue(_ sender: Any) {
        statusLabel.text = "Manual Segue triggered"
        guard let name = nameField.text, !name.isEmpty else{
            let alert = UIAlertController(title:"Hold On", message: "Please enter naeme", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
        performSegue(withIdentifier: "ManualSegue", sender: self)
    }
    @IBAction func programmaticNavigation(_ sender: Any) {
        statusLabel.text = "Programmatic triggered"
        guard let name = nameField.text, !name.isEmpty else{
            let alert = UIAlertController(title:"Hold On", message: "Please enter naeme", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
        let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil)
        guard let vc = sb.instantiateViewController(withIdentifier: "SecondViewController") as? SecondViewController else{
            return
        }
        vc.recievedTitle = "programmatic"
        vc.recievedName = name
        present(vc, animated: true)
    }
    
    @IBAction func unwindToFirstVC(_ sender: UIStoryboardSegue){
        statusLabel.text = "Unwind to FirstVC"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let dest = segue.destination as? SecondViewController{
            if let id = segue.identifier{
                dest.recievedTitle = id
            }else{
                dest.recievedTitle = "No ID"
            }
            if let name = nameField.text{
                dest.recievedName = name
            }else{
                dest.recievedName = "No Name"
            }
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        nameField.layer.cornerRadius = 10
        nameField.clipsToBounds = true
        nameField.layer.borderWidth = 1
//        nameField.layer.borderColor = UIColor.red.cgColor
        
        statusLabel.layer.cornerRadius = 10
        statusLabel.clipsToBounds = true
        statusLabel.layer.borderWidth = 1
    }


}

