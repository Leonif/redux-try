//
//  Thunk.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

protocol Thunk {
    func execute(dispatch: @escaping (Action) -> Void) async
}
