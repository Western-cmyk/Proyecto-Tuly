import Foundation
import SwiftUI
import SafariServices
import Combine // <--- Agrega esto por si acaso

class BlockerManager: ObservableObject {
    // 👇 Agrega esta variable. A veces ObservableObject falla si está vacío.
    @Published var lastUpdate: Date = Date()
    
    func reloadBlocker() {
        let extensionBundleID = "prepatec.App-chinito-vengador.BlockerExtension"
        
        SFContentBlockerManager.reloadContentBlocker(withIdentifier: extensionBundleID) { error in
            DispatchQueue.main.async {
                if let error = error {
                    print("❌ Error recargando: \(error.localizedDescription)")
                } else {
                    print("✅ Reglas actualizadas. Safari está protegido.")
                }
            }
        }
    }
}
