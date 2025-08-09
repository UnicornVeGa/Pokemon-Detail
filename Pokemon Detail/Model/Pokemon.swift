//
//  Pokemon.swift
//  Pokemon Detail
//
//  Created by Cinthya Vélez Grande on 03/08/25.
//

import Foundation

// Este es el modelo abstracto de un pokemon
struct Pokemon{
    // Atributos que tiene un pokemon
    let image: Int
    let name: String
    let move: String
    let ability: String
    
    // Método constructor del modelo
    init(imageId: Int, name: String, move: String, ability: String){
        self.image = imageId
        self.name = name
        self.move = move
        self.ability = ability
    }
    
    init(){
        self.image = -1
        self.name = "Default name"
        self.move = "Default move"
        self.ability = "Default ability"
    }
}
