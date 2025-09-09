//
//  AddNoteScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 28/2/25.
//

import SwiftUI
import SwiftData
import PhotosUI

struct AddNoteScreen: View {
    let myGardenVegetable: MyGardenVegetable
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var noteTitle = ""
    @State private var noteBody = ""
    @State private var imageData: Data?
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    private func saveNote() {
        // save a new note
        let note = Note(title: noteTitle, body: noteBody, myGardenVegetable: myGardenVegetable)
        note.photo = imageData
        myGardenVegetable.notes.append(note)
        try? modelContext.save()
        dismiss()
    }
    
    var body: some View {
        NotesHeader(save: saveNote)
        Form {
            TextField("Title", text: $noteTitle)
            TextEditor(text: $noteBody)
                .frame(minHeight: 200)
            PhotosPicker(selection: $selectedPhotoItem, matching: .images, photoLibrary: .shared()) {
                Label("Select Photo", systemImage: "photo.on.rectangle")
                    .font(.headline)
                    .padding()
                    .background(Color.green.opacity(0.2))
                    .cornerRadius(5)
                    .frame(maxWidth: .infinity)
            }
            .onChange(of: selectedPhotoItem) { oldItem, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        imageData = data
                    }
                }
            }
            
            if let imageData, let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    .frame(height: 200)
                    .frame(maxWidth: .infinity)
                                }
        }
        .navigationTitle("\(myGardenVegetable.vegetable.name) Note")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AddNoteScreen(myGardenVegetable: MyGardenVegetable(vegetable: VegetableData.test, plantOption: .seed))
    }
}
