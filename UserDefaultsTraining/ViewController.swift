//
//  ViewController.swift
//  UserDefaultsTraining
//
//  Created by Сергей Мещеряков on 29.12.2025.
//

import UIKit

class ViewController: UIViewController {
    
    let loginTextField = {
        let textField = UITextField()
        textField.borderStyle = .roundedRect
        textField.placeholder = "Login"
        return textField
    }
    
    lazy var saveButton: UIButton = { [weak self ] in
        var configuration = UIButton.Configuration.filled()
        configuration.title = "Save"
        configuration.baseBackgroundColor = .purple
        configuration.baseForegroundColor = .white
        
        let button = UIButton(configuration: configuration, primaryAction: UIAction { _ in self?.saveLoginButtonDidPress()
        })
        return button
    } ()
    
    override func viewDidLoad() {
        super.viewDidLoad( )
        
        view.backgroundColor = .white
        
        addSubViews()
        
        updateLabelValue()
    }
    
    private func updateLabelValue() {
        // TODO: Получить значения и присвоить лейблу
        
        let login = UserDefaults.standard.string(forKey: "login")
        
        loginTextField().text = login
    }
    
    private func addSubViews() {
        let stack = UIStackView()
        stack.addArrangedSubview(loginTextField())
        stack.addArrangedSubview(saveButton)
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.spacing = 20
        
        view.addSubview(stack)
        
        stack.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        stack.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        
    }
    
private func saveLoginButtonDidPress() {
        
    
    // TODO: сохранить значения
    
    UserDefaults.standard.set(loginTextField().text, forKey: "login")
    
    
    updateLabelValue()
    }

}

