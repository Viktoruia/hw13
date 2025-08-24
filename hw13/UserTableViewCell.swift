//
//  UserTableViewCell.swift
//  hw13
//
//  Created by Виктория  on 24.08.25.
//
import UIKit

class UserTableViewCell: UITableViewCell {
    
    let textsLabel = UILabel()
    var detailsTextLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell(texts: String, details: String?) {
        textsLabel.text = texts
        detailsTextLabel.text = details
        detailsTextLabel.isHidden = details == nil
    }
    
    private func setupLayout() {
        let infoStack = UIStackView(arrangedSubviews: [textsLabel, detailsTextLabel])
        infoStack.axis = .vertical
        infoStack.spacing = 20
        
        infoStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(infoStack)
        
        NSLayoutConstraint.activate([
            infoStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            infoStack.rightAnchor.constraint(equalTo: contentView.rightAnchor, constant: -16),
            infoStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            infoStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
        ])
    }
}
