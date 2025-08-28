//
//  Game.swift
//  PokePoke
//
//  Created by Dobocreate on 2025/08/27.
//

import Foundation

class Game {
    private var pokemon1: Pokemon
    private var pokemon2: Pokemon

    init (pokemon1: Pokemon, pokemon2: Pokemon) {
        self.pokemon1 = pokemon1
        self.pokemon2 = pokemon2
    }
    
    func battle() {
        self.start()
        let (winner, loser) = attack()
        showResult(winner: winner, loser: loser)
    }
    private func start() {
        print("\(pokemon1.name) があらわれた！\(pokemon1.name)のHPは\(pokemon1.hp)だ！")
        print("\(pokemon2.name) があらわれた！\(pokemon2.name)のHPは\(pokemon2.hp)だ！")
    }
    
    private func attack() -> (winner: Pokemon, loser: Pokemon) {
        while true{
            let (first, second) = decideOrder(pokemon1: pokemon1, pokemon2: pokemon2)
            print("先行: \( first.name)！")

            first.attack(target: second)
            if second.isFainted() {
                return (winner: first, loser: second)
            }
            
            second.attack(target: first)
            if first.isFainted() {
                return (winner: second, loser: first)
            }
        }
    }

    private func decideOrder(pokemon1: Pokemon, pokemon2: Pokemon) -> (first: Pokemon, second: Pokemon) {
        if pokemon1.spd > pokemon2.spd {
            return (first: pokemon1, second: pokemon2)
        } else if pokemon2.spd > pokemon1.spd {
            return (first: pokemon2, second: pokemon1)
        } else {
            return Bool.random() ? (first: pokemon1, second: pokemon2) : (first: pokemon2, second: pokemon1)
        }
    }

    private func showResult(winner: Pokemon, loser: Pokemon) {
        print("\(loser.name)はたおれた。\(winner.name)のかち！")
    }
}
