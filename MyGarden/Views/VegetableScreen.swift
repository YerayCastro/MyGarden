//
//  ContentView.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI
import SwiftData

struct VegetableScreen: View {
    @Environment(\.modelContext) var context
    @Environment(VegetablesVM.self) var vm
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 150))

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [items, items, items]) {
                    ForEach(vm.vegetable.vegetables, id: \.self) { vegetable in
                        NavigationLink {
                            VegetableDetailScreen(vegetable: VegetableData(vegetable: vegetable))
                        } label: {
                            VegetableCard(vegetable: VegetableData(vegetable: vegetable))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
                .navigationTitle("Vegetables")
            }
            .task {
                await vm.getData()
            }
        }
    }
}

#Preview {
    NavigationStack {
        VegetableScreen()
            .environment(VegetablesVM.preview)
            .modelContainer(testModelContainer)
    }
}

