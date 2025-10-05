//
//  ViewController.swift
//  edit-list
//
//  Created by Assiya Tleu on 22.09.2025.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var surnameLabel: UILabel!
    
    @IBOutlet weak var phoneLabel: UILabel!
    
    
    @IBOutlet weak var textfield1: UITextField!
    
    
    @IBOutlet weak var textfield2: UITextField!
    
    @IBOutlet weak var textfield3: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func touched(_ sender: Any) {
        let person = Person(name: textfield1.text!, surname: textfield2.text!, phone: textfield3.text!)
        
        do {
            if let data = UserDefaults.standard.data(forKey: "Person") {
                var array = try JSONDecoder().decode([Person].self, from: data)
                
                array.append(person)
                let encodedata = try JSONEncoder().encode(array)
                UserDefaults.standard.set(encodedata, forKey: "Person")
            } else {
                
                let encodedata = try JSONEncoder().encode([person])
                UserDefaults.standard.set(encodedata, forKey: "Person")
            }
            
        } catch {
            print("unable to encode \(error)")
        }
       
        textfield1.text = ""
        textfield2.text = ""
        textfield3.text = ""
        
    }
    
}
