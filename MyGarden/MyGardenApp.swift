//
//  MyGardenApp.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

@main
struct MyGardenApp: App {
    @State var vm =  VegetablesVM()
    
    var body: some Scene {
        WindowGroup {
            VegetableTabView()
                .environment(vm)

        }
        .modelContainer(for: [VegetableData.self, MyGardenVegetable.self, Note.self]) { result in
            guard case .success(let container) = result else {
                return
            }
            let _ = container.mainContext
        }
    }
}
