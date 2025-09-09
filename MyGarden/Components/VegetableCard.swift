//
//  VegetableCellView.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

struct VegetableCard: View {
    let vegetable: VegetableData
    
    var body: some View {
        AsyncImage(url: vegetable.thumbnailImage) { image in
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
                        Text(vegetable.name)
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
                        Text(vegetable.name)
                            .font(.caption)
                            .bold()
                            .padding(.bottom)
                    }
                }
        }
    }
}

#Preview {
    VegetableCard(vegetable: .test)
}
