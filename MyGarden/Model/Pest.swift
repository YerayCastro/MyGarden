//
//  Pest.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData

struct Pest: Codable, Hashable {
    var name: String
        var body: String
        var symptoms: String
        var treatment: String
        var photo: String
        var vegetable: VegetableData?
    
    enum CodingKeys: String, CodingKey {
            case name, symptoms, treatment, photo
            case body = "description"
        }
}
