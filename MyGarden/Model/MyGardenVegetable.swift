//
//  MyGardenVegetable.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData

@Model
class MyGardenVegetable {
    
    var vegetable: VegetableData
    var plantOption: PlantOption
    var datePlanted: Date = Date()
    
    @Relationship(deleteRule: .cascade, inverse: \Note.myGardenVegetable) var notes: [Note] = []
    
    init(vegetable: VegetableData, plantOption: PlantOption) {
        self.vegetable = vegetable
        self.plantOption = plantOption
    }
    
    var daysToHarvest: Int {
        plantOption == .seed ? vegetable.daysToHarvestSeeds: vegetable.daysToHarvestSeedlings
    }
}
