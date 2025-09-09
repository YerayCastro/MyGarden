//
//  MyGardenScreen.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI
import SwiftData

struct MyGardenScreen: View {
    @Environment(\.modelContext) var context
    @Environment(VegetablesVM.self) var vm
    @Query  private var myGardenVegetables2: [MyGardenVegetable]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(myGardenVegetables2) { vegetable in
                    NavigationLink {
                        NoteScreen(myGardenVegetable: vegetable)
                    } label: {
                        MyGardenCell(myGardenVegetable: vegetable)
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let vegetableToDelete = self.myGardenVegetables2[index]
                        self.context.delete(vegetableToDelete)
                    }
                    do {
                        try context.save()
                    } catch {
                        print("Error al guardar el contexto después de la eliminación: \(error)")
                    }
                }
            }
            .navigationTitle("My Garden")
        }
    }
}

#Preview {
    NavigationStack {
        MyGardenScreen()
            .environment(VegetablesVM.preview)
            .modelContainer(testModelContainer)
    }
}
