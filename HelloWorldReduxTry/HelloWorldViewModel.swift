//
//  HelloWorldViewModel.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//
import SwiftUI

final class HelloWorldViewModel: ObservableObject {
    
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

    @Published var text = ""
    
    func tapped() {
        text = source[Int.random(in: 0..<source.count-1)]
    }
}
