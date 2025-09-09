//
//  MyGardenCell.swift
//  MyGarden
//
//  Created by Yery Castro on 26/2/25.
//

import SwiftUI

struct MyGardenCell: View {
    let myGardenVegetable: MyGardenVegetable
    
    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            ImageCell(image: myGardenVegetable.vegetable.thumbnailImage)
            VStack(alignment: .leading) {
                Text(myGardenVegetable.vegetable.name)
                    .font(.headline)
                HStack {
                    Image(systemName: myGardenVegetable.plantOption.icon)
                        .foregroundStyle(.green)
                    if !myGardenVegetable.notes.isEmpty {
                        Image(systemName: "list.clipboard")
                            .foregroundStyle(.green)
                    }
                }
            }
            Spacer()
        }
        .padding()
    }
}

#Preview {
    MyGardenCell(myGardenVegetable: MyGardenVegetable(vegetable: .test, plantOption: .seed))
}
