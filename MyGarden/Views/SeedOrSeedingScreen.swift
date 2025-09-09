//
//  SeedOrSeedingScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 27/2/25.
//

import SwiftUI

struct SeedOrSeedingScreen: View {
    @Environment(\.modelContext) var context
    let onSelected: (PlantOption) -> ()
    @Environment(\.dismiss) private var dismiss
    @Environment(VegetablesVM.self) var vm
    
    var body: some View {
        VStack {
            Text("Choose an Option")
                .font(.headline)
                .bold()
            HStack {
                OptionView(option: .seed) { option in
                    onSelected(option)
                    dismiss()
                }
                OptionView(option: .seedling) { option in
                    onSelected(option)
                    dismiss()
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: 5))
        .padding()
    }
}

#Preview {
    SeedOrSeedingScreen(onSelected: { _ in })
        .environment(VegetablesVM.preview)
        .modelContainer(testModelContainer)
}
