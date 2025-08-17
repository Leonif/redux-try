//
//  Thunk.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

struct GenerateRandomTextThunk: Thunk {
    
    private let asyncService: AsyncService
    
    init(asyncService: AsyncService = AsyncService()) {
        self.asyncService = asyncService
    }
    
    func execute(dispatch: @escaping (Action) -> Void) async {
        dispatch(HelloWorldAction.generateRandomTextStarted)
        do {
            let text = try await asyncService.fetch()
            dispatch(HelloWorldAction.generateRandomTextSuccess(text))
        } catch {
            
        }
    }
}
