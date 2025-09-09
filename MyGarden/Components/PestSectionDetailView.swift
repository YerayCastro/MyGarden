//
//  PetsSectionDetailView.swift
//  MyGarden
//
//  Created by Yery Castro on 3/3/25.
//

import SwiftUI

struct PestSectionDetailView: View {
    let iconName: String
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: iconName)
                    .font(.headline)
                    .foregroundStyle(.green)
                Text(title)
                    .font(.headline)
                    .bold()
            }
            Text(content)
                .font(.body)
                .foregroundStyle(.secondary)
        }
        .padding(.leading)
    }
}

#Preview {
    PestSectionDetailView(
        iconName: "info.circle",
        title: "Description",
        content: "The carrot fly (Psila rosae) is a small, black-bodied insect with an orange head and legs. It is a common pest affecting carrots, parsnips, celery, and other Apiaceae plants. The larvae burrow into the roots of these plants, causing damage that results in stunted growth, discoloration, and increased susceptibility to secondary infections."
    )
}
