//
//  Note.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import Foundation
import SwiftData

@Model
class Note {
    var title: String
    var body: String
    var dateCreated: Date
    @Attribute(.externalStorage) var photo: Data? = nil
    
    var myGardenVegetable: MyGardenVegetable?
    
    init(title: String, body: String, dateCreated: Date = Date(), myGardenVegetable: MyGardenVegetable) {
        self.title = title
        self.body = body
        self.dateCreated = dateCreated
        self.myGardenVegetable = myGardenVegetable
    }
}
