//
//  Reducers.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

func rootReducer(state: AppState, action: Action) -> AppState {
    var newState = state
    newState.helloWorld = helloWorldReducer(state: state.helloWorld, action: action)
    return newState
}
