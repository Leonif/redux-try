//
//  Actions.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

enum HelloWorldAction: Action {
    case generateRandomText
    case generateRandomTextStarted
    case generateRandomTextSuccess(String)
}
