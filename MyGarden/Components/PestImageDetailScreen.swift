//
//  PetsImageDetail.swift
//  MyGarden
//
//  Created by Yery Castro on 3/3/25.
//

import SwiftUI

struct PestImageDetailScreen: View {
    let pest: Pest
    
    var body: some View {
        AsyncImage(url: URL(string: pest.photo)) { image in
            image
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .shadow(radius: 10)
                .frame(maxWidth: .infinity, maxHeight: 300)
        } placeholder: {
            ProgressView()
        }
    }
}

#Preview {
    PestImageDetailScreen(
        pest: Pest(
            name: "Thrips",
            body: "Thrips are tiny, slender insects that feed on plants by puncturing their surfaces and sucking out the contents of cells. They are known to attack a wide variety of plants, including vegetables, fruits, and ornamental plants. Thrips can also transmit plant viruses, making them particularly damaging pests.",
            symptoms: "Infested plants may show silvery or stippled discoloration on leaves, distorted growth, and black fecal spots on the foliage. Flowers may appear deformed, and fruits can develop scars or become misshapen.",
            treatment: "Introduce natural predators such as lacewings and minute pirate bugs to control thrip populations. Use insecticidal soaps or neem oil for organic pest management. Sticky traps can help monitor and reduce adult populations. Remove and destroy heavily infested plants to prevent the spread of thrips and associated plant viruses.",
            photo: "https://www.azamsharp.com/images/thrips.png"
        )
    )
}
