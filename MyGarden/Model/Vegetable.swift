//
//  Vegetable.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData


struct Vegetable: Codable, Hashable {
    var vegetableId: Int
    var vegetableCode: String
    var name: String
    var body: String
    var thumbnailImage: URL?
    var seedDepth: String
    var germinationSoilTemp: String
    var daysToGermination: Int
    var sowIndoors: String
    var sowOutdoors: String
    var phRange: String
    var growingSoilTemp: String
    var spacingBeds: String
    var watering: String
    var light: String
    var goodCompanions: String
    var badCompanions: String
    var sowingDescription: String?
    var growingDescription: String
    var harvestDescription: String
    var active: Bool?
    var season: String
    var daysToHarvestSeeds: Int
    var daysToHarvestSeedlings: Int
    var healthBenefits: String
    
    var pests: [Pest]?
    
    enum CodingKeys: String, CodingKey {
           case vegetableId = "VegetableId"
           case vegetableCode = "VegetableCode"
           case name = "Name"
           case body = "Description"
           case thumbnailImage = "ThumbnailImage"
           case seedDepth = "SeedDepth"
           case germinationSoilTemp = "GerminationSoilTemp"
           case daysToGermination = "DaysToGermination"
           case sowIndoors = "SowIndoors"
           case sowOutdoors = "SowOutdoors"
           case phRange = "PhRange"
           case growingSoilTemp = "GrowingSoilTemp"
           case spacingBeds = "SpacingBeds"
           case watering = "Watering"
           case light = "Light"
           case goodCompanions = "GoodCompanions"
           case badCompanions = "BadCompanions"
           case sowingDescription = "SowingDescription"
           case growingDescription = "GrowingDescription"
           case harvestDescription = "HarvestDescription"
           case active = "Active"
           case season = "Season"
           case daysToHarvestSeeds = "DaysToHarvestSeeds"
           case daysToHarvestSeedlings = "DaysToHarvestSeedlings"
           case healthBenefits = "HealthBenefits"
           case pests = "Pests"
       }
}

