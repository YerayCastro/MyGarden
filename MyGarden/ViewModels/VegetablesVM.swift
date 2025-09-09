//
//  VegetablesVM.swift
//  MyGarden
//
//  Created by Yery Castro on 25/2/25.
//

import SwiftUI
import SwiftData

@Observable
final class VegetablesVM {
    let network: DataInteractor
    
    let vegetable = VegetableLogic()
    var errorMsg = ""
    var showAlert = false
    var search = ""
    
    
    init(network: DataInteractor = Network.shared) {
        self.network = network
    }
    func getData() async {
        do {
            let vegetable = try await network.getVegetables()
            await MainActor.run {
                self.vegetable.vegetables = vegetable
            }
        } catch {
            await MainActor.run {
                self.errorMsg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
}
