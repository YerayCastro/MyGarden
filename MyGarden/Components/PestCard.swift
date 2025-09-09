//
//  PestCell.swift
//  MyGarden
//
//  Created by Yery Castro on 3/3/25.
//

import SwiftUI

struct PestCard: View {
    let pest: Pest
    
    var body: some View {
        AsyncImage(url: URL(string: pest.photo)) { image in
            RoundedRectangle(cornerRadius: 5)
                .fill(LinearGradient(
                    gradient: Gradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 120, height: 150)
                .scaledToFit()
                .overlay {
                    VStack{
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                            .padding()
                        Spacer()
                        Text(pest.name)
                            .font(.caption)
                            .bold()
                            .padding(.bottom)
                    }
                    
                }
            
        }
        placeholder: {
            RoundedRectangle(cornerRadius: 5)
                .fill(LinearGradient(
                    gradient: Gradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 120, height: 150)
                .scaledToFit()
                .overlay {
                    VStack{
                        Image(systemName: "leaf")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                            .padding()
                        Spacer()
                        Text(pest.name)
                            .font(.caption)
                            .bold()
                            .padding(.bottom)
                    }
                    
                }
        }
    }
}

#Preview {
    PestCard(
        pest: Pest(
            name: "Aphids",
            body: "Aphids are small, soft-bodied insects that feed on plant sap by piercing stems, leaves, and buds with their mouthparts. They come in various colors, including green, yellow, black, red, and brown, and reproduce rapidly, often forming large colonies. Aphids are common pests on many types of plants, including vegetables, fruits, and ornamental plants.",
            symptoms: "Infested plants may exhibit curled, yellowed, or distorted leaves. Other symptoms include stunted growth and sticky honeydew on foliage, which can attract ants and lead to the development of sooty mold. Aphids are often visible in clusters on the undersides of leaves or new shoots.",
            treatment: "Introduce beneficial insects like ladybugs, lacewings, and parasitic wasps to naturally control aphid populations. Spray plants with a strong stream of water to dislodge aphids. Apply neem oil, insecticidal soaps, or horticultural oils for organic control. Remove heavily infested leaves or stems to prevent further spread and regularly inspect plants for early signs of infestation.",
            photo: "https://www.azamsharp.com/images/aphids.png"
        )
    )
}
