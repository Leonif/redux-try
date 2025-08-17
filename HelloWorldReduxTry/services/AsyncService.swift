//
//  AsyncService.swift
//  HelloWorldReduxTry
//
//  Created by LEONID NIFANTIJEV on 17.08.2025.
//

final class AsyncService {
    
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
    
    func fetch() async throws -> String {
        await delay(5)
        let randomIndex = Int.random(in: 0..<source.count)
        return source[randomIndex]
    }
}





public func delay(_ seconds: Double) async {
    let duration = UInt64(seconds * 1_000_000_000)
    try? await Task.sleep(nanoseconds: duration)
}

// Вспомогательная функция для задержки, заменяет ваш метод delay
extension Task where Success == Never, Failure == Never {
    static func sleep(seconds: Double) async throws {
        let duration = UInt64(seconds * 1_000_000_000)
        try await Task.sleep(nanoseconds: duration)
    }
}
