//
//  NotesHeader.swift
//  MyGarden
//
//  Created by Yery Castro on 28/2/25.
//

import SwiftUI

struct NotesHeader: View {
    let save: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            
        }
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button {
                    save()
                } label: {
                    Text("Save")
                        .font(.headline)
                        .bold()
                }
                
            }
            ToolbarItem(placement: .cancellationAction) {
                Button {
                    dismiss()
                } label: {
                    Text("Cancel")
                        .font(.headline)
                        .bold()
                }
                
            }
        }
    }
}

#Preview {
    NavigationStack {
        NotesHeader(save: {  })
    }
}
