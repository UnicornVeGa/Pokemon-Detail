//
//  PokemonCell.swift
//  Pokemon Detail
//
//  Created by Cinthya Vélez Grande on 06/08/25.
//

import UIKit

// Este es el modelo de una celda de la tabla principal, que contiene el nombre e imagen de un pokemon
class PokemonCell: UITableViewCell {

    @IBOutlet weak var pokemonImage: UIImageView!
    
    @IBOutlet weak var pokemonLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
