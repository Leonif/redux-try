//
//  Store.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//
import SwiftUI

final class Store: ObservableObject {
    
    @Published private(set) var state: AppState
    private var reducer: (AppState, Action) -> AppState
    
    init(state: AppState = .init(), reducer: @escaping (AppState, Action) -> AppState) {
        self.state = state
        self.reducer = reducer
    }
    
    func dispatch(_ action: Action) {
        DispatchQueue.main.async { [unowned self] in
            self.state = reducer(state, action)
        }
    }
    
    func dispatch(_ thunk: Thunk) {
        Task {
            await thunk.execute(dispatch: dispatch)
        }
    }
}
