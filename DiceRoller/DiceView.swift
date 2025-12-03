//
//  DiceView.swift
//  DiceRoller
//
//  Created by Bruno Amazonas Espinace on 28/11/25.
//

import SwiftUI

struct DiceView: View {
    @State private var numberOfPips: Int = 1
    
    var body: some View {
        VStack {
            Button(){
                withAnimation {
                    numberOfPips = Int.random(in: 1...6)
                }
            } label: {
                Image(systemName: "die.face.\(numberOfPips).fill")
                    .resizable()
                    .frame(maxWidth: 100, maxHeight: 100)
                    .foregroundStyle(.black, .white)
                    .labelStyle(.iconOnly)
                    .font(.system(size: 110))
                    .aspectRatio(1, contentMode: .fit)
            }

            
//            Image(systemName: "die.face.\(numberOfPips).fill")
//                .resizable()
//                .frame(maxWidth: 100, maxHeight: 100)
//                .aspectRatio(1, contentMode: .fit)
//                .foregroundStyle(.black, .white)
//            
//            Button("Roll") {
//                withAnimation {
//                    numberOfPips = Int.random(in: 1...6)
//                }
//            }
//            .buttonStyle(.bordered)
        }
    }
}

#Preview {
    DiceView()
}
