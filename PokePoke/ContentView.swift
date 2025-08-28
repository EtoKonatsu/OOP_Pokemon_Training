//
//  ContentView.swift
//  PokePoke
//
//  Created by Dobocreate on 2025/08/27.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Button(action: {
                //                let game = Game()
                let pikachu = Pikachu()
                let hitokage = Hitokage()
                //                game.battle(pokemon1: pikachu, pokemon2: hitokage)
                let game = Game(pokemon1: pikachu, pokemon2: hitokage)
                game.battle()
            }){
                Text("バトル開始！")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
