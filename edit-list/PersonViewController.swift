//
//  PersonViewController.swift
//  edit-list
//
//  Created by Assiya Tleu on 24.09.2025.
//

import UIKit

class PersonViewController: UIViewController {
    
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var surnameLabel: UILabel!
    
    @IBOutlet weak var phoneLabel: UILabel!
    
    @IBOutlet weak var textfield1: UITextField!
    
    @IBOutlet weak var textfield2: UITextField!
    
    
    @IBOutlet weak var textfield3: UITextField!
    var person = Person(name: "" , surname: "", phone: "")
    
    var index = 0
    
    var arrayPerson: [Person] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        textfield1.text = person.name
        textfield2.text = person.surname
        textfield3.text = person.phone
    }
    
    @IBAction func touched(_ sender: Any) {
        let newPerson = Person(name: textfield1.text!, surname: textfield2.text!, phone: textfield3.text!)
        
        arrayPerson[index] = newPerson
        
        do {
            let encodedata = try JSONEncoder().encode(arrayPerson)
            UserDefaults.standard.set(encodedata, forKey: "Person")
        } catch {
            print("unable to encode \(error)")
        }
        textfield1.text = ""
        textfield2.text = ""
        textfield3.text = ""

    }
    
    
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
