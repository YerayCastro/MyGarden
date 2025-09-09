//
//  OptionView.swift
//  MyGarden
//
//  Created by Yery Castro on 27/2/25.
//

import SwiftUI

struct OptionView: View {
    @Environment(\.modelContext) var modelContext
    let option: PlantOption
    let action: (PlantOption) -> ()
    
    var body: some View {
        Button {
            action(option)
        } label: {
            HStack {
                Image(systemName: option.icon)
                    .foregroundStyle(.green)
                Text(option.title)
                    .font(.subheadline)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.4))
        .cornerRadius(5)
    }
}

#Preview {
    OptionView(option: .seed, action: { _ in })
        .modelContainer(testModelContainer)
}
