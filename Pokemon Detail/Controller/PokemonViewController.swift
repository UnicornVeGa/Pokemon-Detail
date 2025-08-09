//
//  PokemonViewController.swift
//  Pokemon Detail
//
//  Created by Cinthya Vélez Grande on 06/08/25.
//

import UIKit

class PokemonViewController: UIViewController {

    // Instancia de la clase PokemonDataManager
    let dataManager = PokemonDataManager()
    var pokemonPresent = Pokemon()
    
    
    
    @IBOutlet weak var tableView: UITableView!
    
    // Función que se ejecuta al cargar la vista principal
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        // Recuperamos los pokemones con el método fetch de la clase dataManager e imprimimos la cantidad de pokemones que se recuperaron.
        
        dataManager.fetch()
        print("Numero de pokemones: \(dataManager.count())")
    }
    
    
}

extension PokemonViewController: UITableViewDataSource, UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataManager.count()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let imageView = UIImageView(image: UIImage(named: "Pokemon"))
        return imageView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! PokemonCell
        
        let pokemon = dataManager.getPokemon(at: indexPath.row)
        
        cell.pokemonLabel.text = pokemon.name
        cell.pokemonImage.image = UIImage(named: String(describing: pokemon.image))
        return cell
    }
    
    func tableView(_ tableView:UITableView, didSelectRowAt indexPath: IndexPath){
        let pokemon = dataManager.getPokemon(at: indexPath.row)
        pokemonPresent = pokemon
        print("Num: \(pokemon.image), Name: \(pokemon.name), Move: \(pokemon.move), Ability: \(pokemon.ability)")
        self.performSegue(withIdentifier: "modalSegue", sender: self)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationViewController = segue.destination as! PokemonModalViewController
        destinationViewController.pokemonModal = self.pokemonPresent
    }
    
}
