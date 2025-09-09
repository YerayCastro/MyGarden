//
//  ImageDetailScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI

struct VegetableImageDetailScreen: View {
    let vegetable: VegetableData
    
    var body: some View {
        AsyncImage(url: vegetable.thumbnailImage) { image in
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
    VegetableImageDetailScreen(vegetable: .test)
}
