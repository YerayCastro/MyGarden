//
//  PestsDetailScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 3/3/25.
//

import SwiftUI

struct PestDetailScreen: View {
    let pest: Pest
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                PestImageDetailScreen(pest: pest)
                PestSectionDetailView(iconName: "info.circle", title: "Description", content: pest.body)
                PestSectionDetailView(iconName: "exclamationmark.triangle", title: "Symptoms", content: pest.symptoms)
                PestSectionDetailView(iconName: "bandage", title: "Treatment", content: pest.treatment)
            }
        }
        .navigationTitle(pest.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PestDetailScreen(pest: Pest(
            name: "Aphids",
            body: "Aphids are small, soft-bodied insects that feed on plant sap by piercing stems, leaves, and buds with their mouthparts. They come in various colors, including green, yellow, black, red, and brown, and reproduce rapidly, often forming large colonies. Aphids are common pests on many types of plants, including vegetables, fruits, and ornamental plants.",
            symptoms: "Infested plants may exhibit curled, yellowed, or distorted leaves. Other symptoms include stunted growth and sticky honeydew on foliage, which can attract ants and lead to the development of sooty mold. Aphids are often visible in clusters on the undersides of leaves or new shoots.",
            treatment: "Introduce beneficial insects like ladybugs, lacewings, and parasitic wasps to naturally control aphid populations. Spray plants with a strong stream of water to dislodge aphids. Apply neem oil, insecticidal soaps, or horticultural oils for organic control. Remove heavily infested leaves or stems to prevent further spread and regularly inspect plants for early signs of infestation.",
            photo: "https://www.azamsharp.com/images/aphids.png"
        )
    )
    }
}
