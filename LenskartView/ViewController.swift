//
//  ViewController.swift
//  LenskartView
//
//  Created by Amit Kumar on 20/02/26.
//

import UIKit

final class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .white
        
        let cardView = UIView()
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 10
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.3
        cardView.layer.shadowRadius = 4.0
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2.0)
        cardView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cardView)
        
        let storeImageView = UIImageView(image: UIImage(named: "storeImage"))
        storeImageView.contentMode = .scaleAspectFill
        storeImageView.clipsToBounds = true
        storeImageView.layer.cornerRadius = 10
        storeImageView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        storeImageView.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(storeImageView)
        
        let titleLabel = UILabel()
        titleLabel.text = "DLF Galleria"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        storeImageView.addSubview(titleLabel)
        
        let arrowButton = UIButton(type: .system)
        arrowButton.setImage(UIImage(systemName:"chevron.right"), for: .normal)
        arrowButton.translatesAutoresizingMaskIntoConstraints = false
        arrowButton.tintColor = .white
        cardView.addSubview(arrowButton)
        
        let addressLabel = UILabel()
        addressLabel.text = "Some Address"
        addressLabel.font = UIFont.systemFont(ofSize: 16)
        addressLabel.textColor = .black
        addressLabel.numberOfLines = 0
        addressLabel.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(addressLabel)
        
        let timeLabel = UILabel()
        timeLabel.text = "Open till 10:00 PM"
        timeLabel.font = UIFont.systemFont(ofSize: 14)
        timeLabel.textColor = .black
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(timeLabel)
                
        let distanceLabel = UILabel()
        distanceLabel.text = "0.9 km away"
        distanceLabel.font = UIFont.systemFont(ofSize: 14)
        distanceLabel.textColor = .black
        distanceLabel.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(distanceLabel)
        
        let callButton = UIButton(type: .system)
        callButton.setImage(UIImage(systemName: "phone.fill"), for: .normal)
        callButton.layer.cornerRadius = 25
        callButton.tintColor = .black
        callButton.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(callButton)
        
        let bookButton = UIButton(type: .system)
        bookButton.setTitle("Book Free Eye Test", for: .normal)
        bookButton.tintColor = .black
        bookButton.addTarget(self, action: #selector(buttonTapped),for: .touchUpInside)
        bookButton.backgroundColor = .gray
        bookButton.setTitleColor(.black, for: .normal)
        bookButton.layer.cornerRadius = 10
        bookButton.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(bookButton)
                
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            cardView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            storeImageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            storeImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            storeImageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            storeImageView.heightAnchor.constraint(equalToConstant: 180),
            
            titleLabel.topAnchor.constraint(equalTo: storeImageView.bottomAnchor, constant: -40),
            titleLabel.leadingAnchor.constraint(equalTo: storeImageView.leadingAnchor, constant: 16),
            
            arrowButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            arrowButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
                        
            addressLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            addressLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            addressLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            
            timeLabel.topAnchor.constraint(equalTo: addressLabel.bottomAnchor, constant: 9),
            timeLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            
            distanceLabel.centerYAnchor.constraint(equalTo: timeLabel.centerYAnchor),
            distanceLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
                        
            callButton.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 20),
            callButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            callButton.widthAnchor.constraint(equalToConstant: 50),
            callButton.heightAnchor.constraint(equalToConstant: 50),
            
            bookButton.centerYAnchor.constraint(equalTo: callButton.centerYAnchor),
            bookButton.leadingAnchor.constraint(equalTo: callButton.trailingAnchor, constant: 16),
            bookButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            bookButton.heightAnchor.constraint(equalToConstant: 50),
            bookButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
            ])
                       
                        
   }
    
    @objc private func buttonTapped() {
        print("buttonTapped")
    }


}

