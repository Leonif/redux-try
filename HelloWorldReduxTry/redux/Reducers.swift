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


func helloWorldReducer(state: HelloWorldState, action: Action) -> HelloWorldState {
    var newState = state
    guard let helloActions = action as? HelloWorldAction else {
        return newState
    }
    switch helloActions {
    case .generateRandomText:
        let randomIndex = Int.random(in: 0..<state.source.count)
        newState.text = state.source[randomIndex]
    default:
        break
    }
    return newState
}
