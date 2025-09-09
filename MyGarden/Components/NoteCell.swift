//
//  NoteCell.swift
//  MyGarden
//
//  Created by Yery Castro on 28/2/25.
//

import SwiftUI
import SwiftData

struct NoteCell: View {
    let note: Note
    let placeholderImage: URL?
    
    var body: some View {
        HStack {
            if let imageData = note.photo, let uiImage = UIImage(data: imageData) {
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
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                }
            } else {
                ImageCell(image: placeholderImage)
            }
            VStack(alignment: .leading) {
                Text(note.title)
                    .font(.subheadline)
                    .bold()
                Text(note.body)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                Text(note.dateCreated, format: .dateTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        
    }
}

#Preview {
    NoteCell(note: Note(title: "Regarding the plants", body: "Regardin all time", dateCreated: Date.now, myGardenVegetable: .init(vegetable: .test, plantOption: .seed)), placeholderImage: URL(string: "https://www.azamsharp.com/images/pepper.png"))
}
