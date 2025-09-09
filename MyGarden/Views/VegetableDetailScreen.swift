//
//  VegetableDetailScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI
import SwiftData

struct VegetableDetailScreen: View {
    @Environment(VegetablesVM.self) var vm
    @Environment(\.modelContext) var modelContext
    let vegetable: VegetableData
    @State private var showAddToGarden = false
    private func saveVegetableToMyGarden(with plantOption: PlantOption) {
        
        let myGardenVegetable = MyGardenVegetable(vegetable: vegetable, plantOption: plantOption)
        modelContext.insert(myGardenVegetable)
        
        do {
            try modelContext.save()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading) {
                VegetableImageDetailScreen(vegetable: vegetable)
                Text(vegetable.body)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .padding(.top)
                Divider()
                VegetableRow(icon: "leaf", title: "Seed Depth", value: vegetable.seedDepth)
                VegetableRow(icon: "thermometer", title: "Germination Temp", value: vegetable.germinationSoilTemp)
                VegetableRow(icon: "calendar", title: "Days to Germination", value: "\(vegetable.daysToGermination) days")
                VegetableRow(icon: "sun.max", title: "Light Requirement", value: vegetable.light)
                VegetableRow(icon: "drop", title: "Watering", value: vegetable.watering)
                VegetableRow(icon: "leaf.arrow.triangle.circlepath", title: "Companions", value: vegetable.goodCompanions)
                VegetableRow(icon: "exclamationmark.triangle", title: "Bad Companions", value: vegetable.badCompanions)
                VegetableRow(icon: "heart.fill", title: "Health Benefits", value: vegetable.healthBenefits.isEmpty ? "N/A" : vegetable.healthBenefits)
                if let pests = vegetable.pests {
                    VegetableRow(icon: "ladybug", title: "Pests", value: pests.isEmpty ? "N/A": pests.map { $0.name}.joined(separator: ", "))
                }
                Divider()
                VegetableSectionHeader(title: "Growing Tips", label: vegetable.growingDescription)
                VegetableSectionHeader(title: "Harvest Tips", label: vegetable.harvestDescription)
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddToGarden.toggle()
                    } label: {
                        Image(systemName: "plus")
                            .imageScale(.medium)
                            .foregroundStyle(.green)
                    }
                }
            }
            .sheet(isPresented: $showAddToGarden) {
                SeedOrSeedingScreen { option in
                    saveVegetableToMyGarden(with: option)
                }
            }
            .presentationDetents([.medium])
        }
        .navigationTitle(vegetable.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        VegetableDetailScreen(vegetable: .test)
            .modelContainer(testModelContainer)
            .environment(VegetablesVM.preview)
    }
}

