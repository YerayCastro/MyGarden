//
//  ImageCell.swift
//  MyGarden
//
//  Created by Yery Castro on 28/2/25.
//

import SwiftUI

struct ImageCell: View {
    let image: URL?
    
    var body: some View {
        AsyncImage(url: image) { image in
            ZStack {
                RoundedRectangle(cornerRadius: 5)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 60)
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
            }
                
        } placeholder: {
            ProgressView()
            
        }
    }
}

#Preview {
    ImageCell(image: URL(string: "https://www.azamsharp.com/images/pepper.png"))
}
