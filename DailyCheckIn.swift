import Foundation
import SwiftData

@Model
final class DailyCheckIn {
    var date: Date
    
    init(date: Date) {
        self.date = date
    }
}

// Extensión para calcular la racha (lógica simple visual)
extension Array where Element == DailyCheckIn {
    var currentStreak: Int {
        // En un caso real, aquí iría lógica compleja de días consecutivos.
        // Para este MVP, contamos cuántos días has registrado.
        return self.count
    }
}
