//
//  CharacterCell.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import UIKit
import SnapKit

class CharacterCell: UICollectionViewCell {
    
    static let identifier = "CharacterCell"
    
    private let characterImageView = UIImageView()
    private let nameLabel = UILabel()
    private let heightLabel = UILabel()
    private let massLabel = UILabel()
    private let birthYearLabel = UILabel()
    
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        setupConstraints()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func setupUI() {
        
        contentView.addSubview(characterImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(heightLabel)
        contentView.addSubview(massLabel)
        contentView.addSubview(birthYearLabel)
        
        
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
        
        
        characterImageView.contentMode = .scaleAspectFit
        characterImageView.image = UIImage(systemName: "person.fill")
        characterImageView.tintColor = .darkGray
        
        nameLabel.font = .systemFont(ofSize: 16, weight: .bold)
        nameLabel.textColor = .label
        
        heightLabel.font = .systemFont(ofSize: 14, weight: .regular)
        heightLabel.textColor = .secondaryLabel
        
        massLabel.font = .systemFont(ofSize: 14, weight: .regular)
        massLabel.textColor = .secondaryLabel
        
        birthYearLabel.font = .systemFont(ofSize: 14, weight: .regular)
        birthYearLabel.textColor = .secondaryLabel
        
        
        
    }
    
    func setupConstraints() {
        characterImageView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(12)
            $0.leading.trailing.equalToSuperview().inset(12)
            $0.height.equalTo(120)
        }
        nameLabel.snp.makeConstraints {
            $0.top.equalTo(characterImageView.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        heightLabel.snp.makeConstraints {
            $0.top.equalTo(nameLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        massLabel.snp.makeConstraints {
            $0.top.equalTo(heightLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        birthYearLabel.snp.makeConstraints {
            $0.top.equalTo(massLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        
    }
    func configure(with character: StarWarsCharacter) {
        
        
        
        nameLabel.text = character.name
        heightLabel.text = character.height
        massLabel.text = character.mass
        birthYearLabel.text = character.birthYear
        
        
        
    }
    }

