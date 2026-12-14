//
//  ViewController.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    private let networkService = NetworkService()
    private let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
    private var characters: [StarWarsCharacter] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        Task {
            print("Начинаем загрузку персонажей")
            
            do {
                 characters = try await networkService.fetchCharacters()
                
                collectionView.reloadData()
            } catch {
                print (error)
            }
        }
        
        
        setupUI()
        setupConstraints()
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Star Wars Explorer"
        
        view.addSubview(collectionView)
        
        collectionView.backgroundColor = .systemBackground
        collectionView.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.identifier)
        
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    func setupConstraints() {
        collectionView.snp.makeConstraints {
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(12)
            $0.leading.trailing.equalToSuperview().inset(12)
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(12)
        }
    }
    
}

extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return characters.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CharacterCell.identifier,
            for: indexPath
        ) as? CharacterCell else {
            fatalError("Не удалось получить CharacterCell")
        }

        let character = characters[indexPath.item]

        cell.configure(with: character)

        return cell
    }
}

extension ViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 12
        let avalebleWidth = collectionView.bounds.width - spacing
        let cellWidth = avalebleWidth / 2
        
        return CGSize(width: cellWidth, height: 260)
    }
}
