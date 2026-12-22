//
//  ContentView.swift
//  SDGKUBank
//
//  Created by Ariana Osuna  on 14/12/26.
//

import SwiftUI

struct ContentView: View {
    @State var motion:MotionService = MotionService()
    
    var body: some View {
        VStack {
            WalletCard(pitch: motion.pitch, roll: motion.roll)
            Text("Tilt to change the card view").foregroundStyle(.secondary)
            Button("Recenter"){
                motion.recenter()
            }.buttonStyle(.borderedProminent)
        }.padding()
            .onAppear{
                motion.start()
            }
            .onDisappear {
                motion.stop()
            }

    }
}

#Preview {
    ContentView()
}
