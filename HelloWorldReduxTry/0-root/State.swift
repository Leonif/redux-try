//
//  State.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

struct AppState {
    var helloWorld: HelloWorldState
    
    init() {
        self.helloWorld = HelloWorldState()
    }
}
