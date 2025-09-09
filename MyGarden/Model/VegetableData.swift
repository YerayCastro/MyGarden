//
//  DataModel.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData

@Model
final class VegetableData {
    @Attribute(.unique) var vegetableId: Int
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
    
    
    @Relationship(deleteRule: .nullify) var pests: [Pest]?
    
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
    init(vegetableId: Int, vegetableCode: String, name: String, body: String, thumbnailImage: URL? = nil, seedDepth: String, germinationSoilTemp: String, daysToGermination: Int, sowIndoors: String, sowOutdoors: String, phRange: String, growingSoilTemp: String, spacingBeds: String, watering: String, light: String, goodCompanions: String, badCompanions: String, sowingDescription: String? = nil, growingDescription: String, harvestDescription: String, active: Bool? = nil, season: String, daysToHarvestSeeds: Int, daysToHarvestSeedlings: Int, healthBenefits: String, pests: [Pest]? = nil) {
        self.vegetableId = vegetableId
        self.vegetableCode = vegetableCode
        self.name = name
        self.body = body
        self.thumbnailImage = thumbnailImage
        self.seedDepth = seedDepth
        self.germinationSoilTemp = germinationSoilTemp
        self.daysToGermination = daysToGermination
        self.sowIndoors = sowIndoors
        self.sowOutdoors = sowOutdoors
        self.phRange = phRange
        self.growingSoilTemp = growingSoilTemp
        self.spacingBeds = spacingBeds
        self.watering = watering
        self.light = light
        self.goodCompanions = goodCompanions
        self.badCompanions = badCompanions
        self.sowingDescription = sowingDescription
        self.growingDescription = growingDescription
        self.harvestDescription = harvestDescription
        self.active = active
        self.season = season
        self.daysToHarvestSeeds = daysToHarvestSeeds
        self.daysToHarvestSeedlings = daysToHarvestSeedlings
        self.healthBenefits = healthBenefits
        self.pests = pests
    }
    
    convenience init(vegetable: Vegetable, pests: Pest? = nil) {
        self.init(
            vegetableId: vegetable.vegetableId,
            vegetableCode: vegetable.vegetableCode,
            name: vegetable.name,
            body: vegetable.body,
            thumbnailImage: vegetable.thumbnailImage,
            seedDepth: vegetable.seedDepth,
            germinationSoilTemp: vegetable.germinationSoilTemp,
            daysToGermination: vegetable.daysToGermination,
            sowIndoors: vegetable.sowIndoors,
            sowOutdoors: vegetable.sowOutdoors,
            phRange: vegetable.phRange,
            growingSoilTemp: vegetable.growingSoilTemp,
            spacingBeds: vegetable.spacingBeds,
            watering: vegetable.watering,
            light: vegetable.light,
            goodCompanions: vegetable.goodCompanions,
            badCompanions: vegetable.badCompanions,
            sowingDescription: vegetable.sowingDescription,
            growingDescription: vegetable.growingDescription,
            harvestDescription: vegetable.harvestDescription,
            active: vegetable.active,
            season: vegetable.season,
            daysToHarvestSeeds: vegetable.daysToHarvestSeeds,
            daysToHarvestSeedlings: vegetable.daysToHarvestSeedlings,
            healthBenefits: vegetable.healthBenefits,
            pests: vegetable.pests
        )
    }
}
