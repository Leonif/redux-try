//
//  ContentView.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject private var store: Store = .init(reducer: rootReducer)
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(store.state.helloWorld.text)
            Button(action: {
                store.dispatch(HelloWorldAction.generateRandomText)
            }, label: {
                Text("generate")
            })
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
