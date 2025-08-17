//
//  HelloWorldView.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

import SwiftUI

struct HelloWorldView: View {
    
    @ObservedObject private var store: Store = .init(reducer: rootReducer)
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            if store.state.helloWorld.isLoading {
                ProgressView("Loading ...")
            } else {
                Text(store.state.helloWorld.text)
            }
            Button(action: {
                store.dispatch(GenerateRandomTextThunk())
            }, label: {
                Text("generate")
            })
        }
        .padding()
    }
}

#Preview {
    HelloWorldView()
}
