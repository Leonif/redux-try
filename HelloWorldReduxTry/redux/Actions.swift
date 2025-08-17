//
//  Actions.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

// Base action
protocol Action {
    
}

enum HelloWorldAction: Action {
    case generateRandomText
    case setText(String)
}
