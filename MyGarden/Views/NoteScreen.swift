//
//  NoteScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 28/2/25.
//

import SwiftUI
import SwiftData

struct NoteScreen: View {
    let myGardenVegetable: MyGardenVegetable
    @Environment(\.modelContext) private var modelContext
    @State private var addNotePresented = false
    var body: some View {
        List {
            ForEach(myGardenVegetable.notes) { note in
                NoteCell(note: note, placeholderImage: myGardenVegetable.vegetable.thumbnailImage)
            }
        }
        .navigationTitle("Notes")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    addNotePresented = true
                } label: {
                    Text("Add Note")
                        .font(.headline)
                        .bold()
                }
            }
        }
        .sheet(isPresented: $addNotePresented) {
            NavigationStack {
                AddNoteScreen(myGardenVegetable: myGardenVegetable)
            }
        }
    }
}

