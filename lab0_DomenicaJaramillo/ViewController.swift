//
//  ViewController.swift
//  lab0_DomenicaJaramillo
//
//  Created by Domenica Jaramillo on 8/20/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var morePetsSwitch: UISwitch!
    @IBOutlet weak var morePetsStepper: UIStepper!
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var schoolNameTextField: UITextField!
    
    @IBOutlet weak var yearSegmentedControl: UISegmentedControl!
    
    @IBOutlet weak var numberofPetsLabel: UILabel!
    @IBAction func stepperDidChange(_ sender: UIStepper) {
          
          numberofPetsLabel.text = "\(Int(sender.value))"
      }
    
    @IBAction func introduceSelfDidTapped(_ sender: UIButton) {
            
            // Lets us choose the title we have selected from the segmented control
            // In our example that is whether it is first, second, third or forth
            let year = yearSegmentedControl.titleForSegment(at: yearSegmentedControl.selectedSegmentIndex)
            
            // Creating a constant of type string that holds an introduction. The introduction receives the values from the outlet connections.
        let introduction = """
My name is \(firstNameTextField.text!) \(lastNameTextField.text!) and I attend to \(schoolNameTextField.text!). 
            I am currently in my \(year!) year and I own \(numberofPetsLabel.text!) dogs.
        It is \(morePetsSwitch.isOn) that I want more pets.
"""
            
            //print(introduction)
        let alertController = UIAlertController(title: "Introduction", message: introduction, preferredStyle: .alert)
        let action = UIAlertAction(title: "Nice to meet you!", style: .default, handler: nil)
        alertController.addAction(action)
        present(alertController, animated: true, completion: nil)
        }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

