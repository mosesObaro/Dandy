//
//  ViewController.swift
//  Dandy
//
//  Created by Obaro Moses on 16/09/2025.
//

//7af49399736c29f41d169443fa9ea5f4 
import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var fromCurrencyField: CurrencyTextField!
    @IBOutlet weak var toCurrencyField: CurrencyTextField!
    
    private var countries: [Country] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpView()
        setUpFields()
    }
    
    private func setUpView(){
        let menuButton = UIBarButtonItem(
            image: UIImage(systemName: "line.3.horizontal"),
            style: .plain,
            target: self,
            action: #selector(openMenu)
        )
        
        let signUpButton = UIBarButtonItem(
            title: "Sign Up",
            style: .plain,
            target: self,
            action: #selector(signUpTapped)
        )
        
        navigationItem.rightBarButtonItem = signUpButton
        navigationItem.leftBarButtonItem = menuButton

    }
    
    @objc private func openMenu(){
        print("Sign Up tapped")
    }
    
    @objc private func signUpTapped() {
        print("Sign Up tapped")
    }
    
    private func setUpFields(){
        countries = JsonLoader.loadCountries()
        
        if let first = countries.first {
            fromCurrencyField.country = first
            fromCurrencyField.text = fromCurrencyField.country?.currency.name
            toCurrencyField.country = countries[1]
            toCurrencyField.text = toCurrencyField.country?.currency.name
        }
    }

    

}

