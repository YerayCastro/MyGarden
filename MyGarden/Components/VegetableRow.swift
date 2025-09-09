//
//  VegetableRow.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

struct VegetableRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .bold()
                .foregroundStyle(.green)
                .frame(width: 20, height: 20)
            VStack(alignment: .leading) {
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.body)
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    VegetableRow(icon: "leaf", title: "Seed Depth", value: "1/4-1/2\" (6-13 mm)")
}
