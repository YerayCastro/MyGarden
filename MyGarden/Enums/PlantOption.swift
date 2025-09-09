//
//  PlantOption.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

enum PlantOption: String, Codable, CaseIterable, Identifiable {
    case seed
    case seedling
    
    var title: String {
        switch self {
            case .seed:
                return "Seed"
            case .seedling:
                return "Seedling"
        }
    }
    
    var icon: String {
        switch self {
            case .seed:
                return "leaf.fill"
            case .seedling:
                return "leaf.arrow.circlepath"
        }
    }
    var id: Self { self }
}
