//
//  PokemonModalViewController.swift
//  Pokemon Detail
//
//  Created by Cinthya Vélez Grande on 07/08/25.
//

import UIKit

class PokemonModalViewController: UIViewController {
    
    var pokemonModal = Pokemon()
    
    @IBOutlet weak var pokemonNameLabel: UILabel!
    @IBOutlet weak var pokemonBigImage: UIImageView!
    @IBOutlet weak var pokemonMoveLabel: UILabel!
    @IBOutlet weak var pokemonAbilityLabel: UILabel!
    
    @IBAction func returnButton(_ sender: UIButton) {
        print("Botón tocado")
        dismiss(animated: true, completion: nil)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        print("Hola desde modal view")
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        pokemonNameLabel.text = pokemonModal.name
        pokemonBigImage.image = UIImage(named: String(describing: pokemonModal.image))
        pokemonMoveLabel.text = "Movimiento: \(pokemonModal.move)"
        pokemonAbilityLabel.text = "Habilidad: \(pokemonModal.ability)"
    }

}
