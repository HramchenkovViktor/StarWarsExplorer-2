//
//  ViewController.swift
//  StarWarsExplorer№2
//
//  Created by Виктор on 14.12.2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let networkService = NetworkService()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        Task {
            print("Начинаем загрузку персонажей")
            
            do {
                let characters = try await networkService.fetchCharacters()
                
                for chracter in characters {
                    print(chracter.name)
                }
                
            } catch {
                print (error)
            }
        }
        
        
    }
}

