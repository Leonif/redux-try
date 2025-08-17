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

struct HelloWorldState {
    var text: String = ""

    var source: [String] = [
        "Hello, World!",
        "Привет, Мир!",
        "Bonjour le Monde!",
        "Hola Mundo!",
        "Ciao Mondo!",
        "Hallo Welt!",
        "Olá Mundo!",
        "こんにちは世界!",
        "안녕하세요 세계!",
        "Здравствуй, Мир!"
    ]
}
