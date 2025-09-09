//
//  DataTest.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

struct DataTest: DataInteractor {
    let docURL = URL.documentsDirectory.appending(path: "vegetables.json")
    let url = Bundle.main.url(forResource: "vegetablesTest", withExtension: "json")!
    func getVegetables() async throws -> [Vegetable] {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        return try decoder.decode([Vegetable].self, from: data)
    }
}

extension VegetablesVM {
    static let preview = VegetablesVM(network: DataTest())
}

extension VegetableData {
    static let test = VegetableData(
        vegetableId: 4,
        vegetableCode: "001",
        name: "Carrot",
        body: "A versatile root vegetable commonly orange, but also available in purple, red, yellow, and white varieties. Carrots are known for their sweet flavor and high beta-carotene content, making them a nutritious addition to meals.",
        thumbnailImage: URL(string: "https://www.azamsharp.com/images/carrot.png") ?? URL(string: ""),
        seedDepth: "1/4-1/2\" (6-13 mm)",
        germinationSoilTemp: "75 F (24 C)",
        daysToGermination: 6,
        sowIndoors: "Not recommended",
        sowOutdoors: "Spring to summer",
        phRange: "5.5-6.5",
        growingSoilTemp: "60-70 F (16-21 C)",
        spacingBeds: "2\" (5 cm)",
        watering: "Moderate",
        light: "Full sun",
        goodCompanions: "Bean, cabbage, chive, leaf lettuce",
        badCompanions: "Celery, dill, parsnip",
        growingDescription: "The seeds will start to sprout in couple of weeks. When watering the seeds make sure to avoid getting the leaves wet. The wetting of leaves can result in burning holes into the leaves from the sun.",
        harvestDescription: "Harvest the carrots when bit that sticks out of the ground is the diameter of a quarter. Dig them up carefully so as not to damage the root.",
        season: "Spring,Fall,Summer,Winter",
        daysToHarvestSeeds: 90,
        daysToHarvestSeedlings: 70,
        healthBenefits: "Rich in beta-carotene, carrots promote eye health, boost immunity, and support healthy skin.",
        pests: [Pest(
            name: "Carrot Fly",
            body: "The carrot fly (Psila rosae) is a small, black-bodied insect with an orange head and legs. It is a common pest affecting carrots, parsnips, celery, and other Apiaceae plants. The larvae burrow into the roots of these plants, causing damage that results in stunted growth, discoloration, and increased susceptibility to secondary infections.",
            symptoms: "Rust-colored tunnels in the roots, yellowing and wilting foliage, and cracking of roots. Severely infested plants may rot and fail to thrive.",
            treatment: "Use fine mesh netting to cover plants and prevent adult flies from laying eggs. Practice crop rotation to disrupt the lifecycle of the pest. Remove and destroy infested plants immediately to prevent the spread of larvae. Companion planting with strong-smelling plants such as onions or garlic can also deter carrot flies.",
            photo: "https://www.azamsharp.com/images/carrotfly.png"
        )]
    )
}

extension Vegetable {
    static let test = Vegetable(
        vegetableId: 4,
        vegetableCode: "001",
        name: "Carrot",
        body: "A versatile root vegetable commonly orange, but also available in purple, red, yellow, and white varieties. Carrots are known for their sweet flavor and high beta-carotene content, making them a nutritious addition to meals.",
        thumbnailImage: URL(string: "https://www.azamsharp.com/images/carrot.png") ?? URL(string: ""),
        seedDepth: "1/4-1/2\" (6-13 mm)",
        germinationSoilTemp: "75 F (24 C)",
        daysToGermination: 6,
        sowIndoors: "Not recommended",
        sowOutdoors: "Spring to summer",
        phRange: "5.5-6.5",
        growingSoilTemp: "60-70 F (16-21 C)",
        spacingBeds: "2\" (5 cm)",
        watering: "Moderate",
        light: "Full sun",
        goodCompanions: "Bean, cabbage, chive, leaf lettuce",
        badCompanions: "Celery, dill, parsnip",
        growingDescription: "The seeds will start to sprout in couple of weeks. When watering the seeds make sure to avoid getting the leaves wet. The wetting of leaves can result in burning holes into the leaves from the sun.",
        harvestDescription: "Harvest the carrots when bit that sticks out of the ground is the diameter of a quarter. Dig them up carefully so as not to damage the root.",
        season: "Spring,Fall,Summer,Winter",
        daysToHarvestSeeds: 90,
        daysToHarvestSeedlings: 70,
        healthBenefits: "Rich in beta-carotene, carrots promote eye health, boost immunity, and support healthy skin.",
        pests: [Pest(
            name: "Carrot Fly",
            body: "The carrot fly (Psila rosae) is a small, black-bodied insect with an orange head and legs. It is a common pest affecting carrots, parsnips, celery, and other Apiaceae plants. The larvae burrow into the roots of these plants, causing damage that results in stunted growth, discoloration, and increased susceptibility to secondary infections.",
            symptoms: "Rust-colored tunnels in the roots, yellowing and wilting foliage, and cracking of roots. Severely infested plants may rot and fail to thrive.",
            treatment: "Use fine mesh netting to cover plants and prevent adult flies from laying eggs. Practice crop rotation to disrupt the lifecycle of the pest. Remove and destroy infested plants immediately to prevent the spread of larvae. Companion planting with strong-smelling plants such as onions or garlic can also deter carrot flies.",
            photo: "https://www.azamsharp.com/images/carrotfly.png"
        )]
    )
}
