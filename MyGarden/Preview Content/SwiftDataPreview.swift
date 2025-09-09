//
//  SwiftDataPreview.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData
//
@MainActor
var testModelContainer: ModelContainer = {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: VegetableData.self, configurations: config)
        
        let vegetableTest = VegetableData(vegetable: .test)
        
        
        container.mainContext.insert(vegetableTest)
        return container
    } catch {
        fatalError("Error creando la base de datos para preview.")
    }
}()
