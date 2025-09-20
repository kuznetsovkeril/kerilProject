//
//  ViewController.swift
//  kerilProject
//
//  Created by keril on 08.08.2025.
//

import UIKit

class ViewController: UIViewController {
    
    private let helper = Helper()
    private let userRepository = UserRepository()
    private let fullNameLabel = UILabel()
    private let randomButton = RandomButton(title: "Hide User", color: .green, hasShadow: true)
    private let randomButtonTwo = RandomButton(title: "Show New User", color: .red)
    private let stackView = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        
        let users = userRepository.getUsers()
        
        setupLabel(users)
        setupStackView()
        view.addSubviews([stackView])
        setupLayout()
    }
}

// MARK: - Setup View
extension ViewController {
    private func setupLabel(_ users: [User]) {
        let fullName = helper.getRandomPerson(users)
        fullNameLabel.text = fullName
        fullNameLabel.font = .systemFont(ofSize: Constant.font20, weight: .bold)
        fullNameLabel.textColor = .black
        fullNameLabel.textAlignment = .center
    }
    
    private func setupStackView() {
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .center
        stackView.spacing = 0
        
        stackView.addArrangedSubviews([fullNameLabel, randomButton, randomButtonTwo])
    }
}

// MARK: - Setup Layout
extension ViewController {
    private func setupLayout() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.topAnchor, constant: 100),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stackView.heightAnchor.constraint(equalToConstant: 60),
            
            randomButton.widthAnchor.constraint(equalToConstant: 130),
            randomButton.heightAnchor.constraint(equalToConstant: 40),
            randomButtonTwo.widthAnchor.constraint(equalToConstant: 130),
            randomButtonTwo.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}

// MARK: - Nested Types
extension ViewController {
    enum Constant {
        static let font20: CGFloat = 20
    }
}
