//
//  Reducers.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

func helloWorldReducer(state: HelloWorldState, action: Action) -> HelloWorldState {
    var newState = state
    guard let helloActions = action as? HelloWorldAction else {
        return newState
    }
    switch helloActions {
    case .generateRandomTextStarted:
        newState.isLoading = true
    case let .generateRandomTextSuccess(value):
        newState.text = value
        newState.isLoading = false
    default:
        break
    }
    return newState
}
