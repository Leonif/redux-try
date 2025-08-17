//
//  ContentView.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var vm = HelloWorldViewModel()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(vm.text)
            Button(action: vm.tapped, label: {
                Text("generate")
            })
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
