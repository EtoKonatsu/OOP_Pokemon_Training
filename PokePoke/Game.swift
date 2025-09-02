//
//  Game.swift
//  PokePoke
//
//  Created by Dobocreate on 2025/08/27.
//

import Foundation

protocol PokemonInterface {
    var name: String { get }
    var hp: Int { get set }
    var atk: Int { get }
    var spd: Int { get }

    func attack(target: PokemonInterface)
    func attackMassage(target: PokemonInterface)
    func isFainted() ->Bool
}

class Game {
    private var pokemon1: PokemonInterface
    private var pokemon2: PokemonInterface

    init (pokemon1: PokemonInterface, pokemon2: PokemonInterface) {
        self.pokemon1 = pokemon1
        self.pokemon2 = pokemon2
    }

    func battle() {
        start()
        let (winner, loser) = attack()
        showResult(winner: winner, loser: loser)
    }
    private func start() {
        print("\(pokemon1.name) があらわれた！\(pokemon1.name)のHPは\(pokemon1.hp)だ！")
        print("\(pokemon2.name) があらわれた！\(pokemon2.name)のHPは\(pokemon2.hp)だ！")
    }

    private func attack() -> (winner: PokemonInterface, loser: PokemonInterface) {
        while true{
            var (first, second) = decideOrder(pokemon1: pokemon1, pokemon2: pokemon2)
            print("先行: \( first.name)！")

            second.hp -= first.atk
            first.attack(target: second)
            if second.isFainted() {
                return (winner: first, loser: second)
            }

            first.hp -= second.atk
            second.attack(target: first)
            if first.isFainted() {
                return (winner: second, loser: first)
            }
        }
    }

    private func decideOrder(pokemon1: PokemonInterface, pokemon2: PokemonInterface) -> (first: PokemonInterface, second: PokemonInterface) {
        if pokemon1.spd > pokemon2.spd {
            return (first: pokemon1, second: pokemon2)
        } else if pokemon2.spd > pokemon1.spd {
            return (first: pokemon2, second: pokemon1)
        } else {
            return Bool.random() ? (first: pokemon1, second: pokemon2) : (first: pokemon2, second: pokemon1)
        }
    }

    private func showResult(winner: PokemonInterface, loser: PokemonInterface) {
        print("\(loser.name)はたおれた。\(winner.name)のかち！")
    }
}


