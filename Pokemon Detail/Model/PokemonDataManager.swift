//
//  PokemonDataManager.swift
//  Pokemon Detail
//
//  Created by Cinthya Vélez Grande on 06/08/25.
//

import Foundation

class PokemonDataManager{
    // Atributo privado de la clase, un array de elementos de tipo "Pokemon"
    private var pokemons: [Pokemon] = []
    
    // Este diccionario simula ser un servicio de información de un repositorio remoto
    let pokemonDictionary: [Int: (String, String, String)] = [
        0: ("Wartortle", "Pistola Agua", "Torrente"),
        1: ("Bulbasaur", "Látigo cepa", "Espesura"),
        2: ("Blastoise", "Hidrobomba", "Torrente"),
        3: ("Butterfree", "Psicocarga", "Enjambre"),
        4: ("Ivysaur", "Látigo cepa", "Espesura"),
        5: ("Jigglypuff", "Canto", "Gran Encanto"),
        6: ("Charmander", "Ascuas", "Mar Llamas"),
        7: ("Meowth", "Golpe Furia", "Recogida"),
        8: ("Alakazam", "Psíquico", "Sincronía"),
        9: ("Pidgeotto", "Picotazo", "Ojo Compuesto"),
        10: ("Raichu", "Impactrueno", "Electricidad Estática"),
        11: ("Rattata", "Doble Filo", "Impulsor"),
        12: ("Vaporeon", "Hidrobomba", "Absorbe-Agua"),
        13: ("Jynx", "Psicocarga", "Dentellada Gélida"),
        14: ("Venusaur", "Látigo Cepa", "Espesura"),
        15: ("Vulpix", "Lanzallamas", "Absorbe-Fuego"),
        16: ("Slowbro", "Surf", "Potencia"),
        17: ("Seel", "Pistola Agua", "Cura Lluvia"),
        18: ("Fearow", "Pico Taladro", "Ojo Compuesto"),
        19: ("Wigglytuff", "Canto", "Gran Encanto"),
        20: ("Scyther", "Ataque Ala", "Experto Corte"),
        21: ("Golduck", "Surf", "Absorbe-Agua"),
        22: ("Lapras", "Surf", "Hidratación"),
        23: ("Sandshrew", "Excavar", "Fuga")
    ]

    
    // Función para recuperar los pokemones del diccionario consultado:
    // Itera sobre los pokemones del diccionario y añade al array "pokemons" un nuevo pokemon inicializado con la info del pokemon iterado.
    func fetch(){
        for pokemon in pokemonDictionary{
            pokemons.append(Pokemon(imageId: pokemon.key,
                                    name: pokemon.value.0,
                                    move: pokemon.value.1,
                                    ability: pokemon.value.2))
        }
        // Ordenamiento del array de pokemones por ID de imagen
        pokemons.sort{ $0.image < $1.image }
    }
    
    // Función que recupera un pokemon en una posición específica:
    // Tiene como parámetro un entero que es el índice o posición del pokemon a recuperar en el array y retorna un elemento de tipo pokemon.
    func getPokemon(at index: Int) -> Pokemon{
        return pokemons[index]
    }
    
    // Función que retorna la cantidad de elementos que tiene el array de pokemones
    func count() -> Int{
        return pokemons.count
    }
    
}
