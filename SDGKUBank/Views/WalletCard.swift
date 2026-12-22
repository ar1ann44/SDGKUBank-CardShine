//
//  WalletCard.swift
//  SDGKUBank
//
//  Created by Ariana Osuna  on 14/12/26.
//


//task 1 create a card
//task 2 create the shine of the card
//task 3 put them together

import SwiftUI

struct WalletCard:View {
    
    let pitch : Double
    let roll : Double
    ///MAIN VIEW
    var body: some View {
        
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(
                    colors: [.teal, .blue, .indigo],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing)
            )
            .overlay(circles)
            .overlay(cardContent)
            .overlay(shine)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .frame(width: 340, height: 214)
            .rotation3DEffect(
                .radians(pitch*0.6), axis: (x: 1, y: 0, z: 0), perspective: 0.5
            )
            .rotation3DEffect(.radians(roll*0.6), axis: (x:0, y: 1, z: 0), perspective: 0.5
            )
            .shadow(
                color: .black.opacity(0.35),
                radius: 20,
                x: -roll * 40,
                y: 12 - pitch * 40
            )
        


    }
    
    private var shine:some View{
        LinearGradient(
            stops: [
                .init(color:.clear,location:0.35),
                .init(color:.white.opacity(0.55),location:0.5),
                .init(color:.clear,location:0.65)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .frame(width: 700, height: 450)
        .offset(x:roll * 400, y:pitch * 400)
        .blendMode(.overlay)
        
    }
    
    
    // soft circles to decorate the card
    private var circles:some View{
        ZStack{
            Circle()
                .fill(.white.opacity(0.12))
                .frame(width: 220, height: 220)
                .offset(x: 130, y: -70)
            Circle()
                .fill(.white.opacity(0.08))
                .frame(width: 180, height: 180)
                .offset(x: 80, y: 90)
        }
    }
    
    /// Sub View
    private var cardContent: some View{
        VStack(alignment: .leading){
            
            HStack{
                Text("SDGKU Bank")
                    .font(.title2)
                    .bold()
                Spacer()
                Image(systemName: "wave.3.right")
            }
            
            Spacer()
            RoundedRectangle(cornerRadius: 6)
                .fill(.yellow.gradient)
                .frame(width: 44, height: 32)
            
            Spacer()
            
            Text("XXXX XXXX XXXX 0730")
                .font(.headline)
                .monospaced()
            HStack{
                Text("Ariana Osuna")
                Spacer()
                Text("12/14")
            }
        }.foregroundStyle(.white)
            .padding(20)
    }
    
    
}


#Preview {
    WalletCard(pitch: 0.4, roll: 0.6)
}
