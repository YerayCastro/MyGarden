//
//  Network.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation

protocol DataInteractor {
    var docURL: URL { get }
    func getVegetables() async throws -> [Vegetable]
}

struct Network: DataInteractor {
    static let shared = Network()
    let docURL = URL.documentsDirectory.appending(path: "vegetables.json")
    func getVegetables() async throws -> [Vegetable] {
        try await getJSON(request: .get(url: .urlVegetable), type: [Vegetable].self)
    }
}
