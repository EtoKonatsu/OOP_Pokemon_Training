//
//  Pokemon.swift
//  PokePoke
//
//  Created by Dobocreate on 2025/08/27.
//

import Foundation

class Pokemon: PokemonInterface {
    //    let name: String
    //    let hp: Int
    //    let atk: Int
    private var pokemonName: String
    private var maxHp: Int
    private var currentHp: Int
    fileprivate var attackPower: Int
    private var speed: Int
    
    
    
    init(name: String, hp: Int, atk: Int, spd: Int) {
        //        self.name = name
        //        self.hp = hp
        //        self.atk = atk
        self.pokemonName = name
        self.maxHp = hp * 2
        self.currentHp = min(max(0,hp),maxHp)
        self.attackPower = atk
        self.speed = spd
        
    }
    var name: String {
        get{
            return pokemonName
        }
    }
    
    var hp: Int {
        get {
            return currentHp
        }set {
            if newValue < 0 {
                currentHp = 0
            }else if newValue > maxHp{
                self.currentHp = maxHp
            }else{
                currentHp = newValue
            }
        }
    }

    var atk: Int {
        get {
            return attackPower
        }
    }

    var spd: Int {
        get{
            return speed
        }
    }
    
    func attack(target: PokemonInterface) {
        print("\(name)のこうげき！", terminator: "")
        attackMassage(target: target)
    }
    
    func attackMassage(target: PokemonInterface){
    }
    
    func isFainted() -> Bool {
        return currentHp <= 0
    }
    
    
    
}

class Pikachu: Pokemon{
    init() {
        super.init(name: "ピカチュウ", hp: 20, atk: 10, spd: 22)
    }
    override func attackMassage(target: PokemonInterface){
        print("10万ボルト！\(target.name)は\(attackPower)ダメージもらった！\(target.name)のHPは\(target.hp)だ！")
    }
}

class Hitokage: Pokemon{
    init() {
        super.init(name: "ヒトカゲ", hp: 18, atk: 5, spd: 33)
    }
    override func attackMassage(target: PokemonInterface){
        print("ひのこ！\(target.name)は\(attackPower)ダメージもらった！\(target.name)のHPは\(target.hp)だ！")
    }
}
