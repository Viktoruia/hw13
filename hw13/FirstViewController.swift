//
//  FirstViewController.swift
//  hw13
//
//  Created by Виктория  on 24.08.25.
//

import UIKit

class FirstViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let tableView = UITableView(frame: .zero, style: .insetGrouped)
    
    let languages = ["Swift", "Java", "Python", "Kotlin", "C++",
                             "JavaScript", "C#", "Rust", "Go", "Ruby"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemCyan
        navigationItem.title = "Tabel"
        
        configureTableView()
    }
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 20
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "UserTableViewCell",
            for: indexPath
        ) as? UserTableViewCell else {
            fatalError("Не удалось создать ячейку UserTableViewCell")
        }
        
        if indexPath.row < 10 {
            cell.configureCell(texts: "Индекс: \(indexPath.row)", details: "Секция: \(indexPath.section)")
        } else {
            let languageIndex = indexPath.row - 10
            cell.configureCell(texts: languages[languageIndex], details: nil)
            }
        
        return cell
        
    }
    
    private func configureTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UserTableViewCell.self, forCellReuseIdentifier: "UserTableViewCell")
        
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

}

