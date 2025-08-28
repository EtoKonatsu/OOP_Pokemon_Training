//
//  NoOopPokePoke.swift
//  PokePoke
//
//  Created by Dobocreate on 2025/08/27.
//


func main() {
    let pikachu: String = "ピカチュウ"
    let hitokage: String = "ヒトカゲ"
    var hp_pikachu: Int = 20
    var hp_hitokage: Int = 18

    print("\(pikachu)があらわれた。\(pikachu)のHPは\(hp_pikachu)だ。")
    print("\(hitokage)があらわれた。\(hitokage)のHPは\(hp_hitokage)だ。")

    while true {
        hp_hitokage = attack_pikachu(pokemon: hitokage, hp: hp_hitokage)
        if check_fainted(hp: hp_hitokage){
            print("\(hitokage)はたおれた。\(pikachu)のかち！")
            break
        }


        hp_pikachu = attack_hitokage(pokemon: pikachu, hp: hp_pikachu)
        if check_fainted(hp: hp_pikachu){
            print("\(pikachu)はたおれた。\(hitokage)のかち！")
            break
        }
    }
}

func attack_pikachu(pokemon: String, hp: Int) -> Int{
    var newHp = hp
    if newHp - 10 > 0{
        newHp = newHp - 10
    }else{
        newHp = 0
    }
    print("ピカチュウのこうげき！１０万ボルト！\(pokemon) は10ダメージもらった。\(pokemon)のHPは\(newHp)だ。")
    return newHp
}

func attack_hitokage(pokemon: String, hp: Int) -> Int{
    var newHp = hp
    if newHp - 5 > 0{
        newHp = newHp - 5
    }else{
        newHp = 0
    }
    print("ヒトカゲのこうげき！ヒノコ！\(pokemon) は5ダメージもらった。\(pokemon)のHPは\(newHp)だ。")
    return newHp
}

func check_fainted(hp: Int) -> Bool{
    if hp <= 0{
        return true
    }else{
        return false
    }
}
