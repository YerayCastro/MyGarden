//
//  PestScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 2/3/25.
//

import SwiftUI

struct PestScreen: View {
    @Environment(VegetablesVM.self) var vm
    @State private var items = GridItem(.flexible(minimum: 100, maximum: 150))
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [items, items, items]) {
                    ForEach(vm.vegetable.vegetables, id: \.self) { pest in
                        if let pests = pest.pests {
                            ForEach(pests, id: \.self) { pest in
                                NavigationLink {
                                    PestDetailScreen(pest: pest)
                                } label: {
                                    PestCard(pest: pest)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Pests")
            .padding()
        }
        .task {
            await vm.getData()
        }
    }
}

#Preview {
    PestScreen()
        .environment(VegetablesVM.preview)
}
