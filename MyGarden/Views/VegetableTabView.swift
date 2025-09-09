//
//  VegetableTabView.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

struct VegetableTabView: View {
    @Environment(\.modelContext) var context
    @Environment(VegetablesVM.self) var vm
    var body: some View {
        TabView {
            Tab {
                VegetableScreen()
            } label: {
                Label("Vegetables", systemImage: "leaf")
            }
            Tab {
                MyGardenScreen()
            } label: {
                Label("My Garden", systemImage: "house")
            }
            Tab {
                PestScreen()
            } label: {
                Label("Pests", systemImage: "ladybug")
            }
        }
        .task {
            await vm.getData()
        }
    }
}

#Preview {
    
        VegetableTabView()
        .environment(VegetablesVM.preview)
        .modelContainer(testModelContainer)
    
}
