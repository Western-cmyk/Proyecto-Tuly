import Foundation

struct DailyTip {
    let title: String
    let content: String
    let icon: String
}

class TipsManager {
    static let shared = TipsManager()
    
    let tips: [DailyTip] = [
        DailyTip(title: "Neuroplasticidad", content: "Tu cerebro es flexible. Cada vez que resistes un impulso, estás físicamente reconectando tus neuronas para ser más fuerte.", icon: "brain.head.profile"),
        DailyTip(title: "El efecto Cooledge", content: "La pornografía engaña a tu sistema de dopamina prometiendo novedad infinita. Lo real es la conexión, no la novedad.", icon: "bolt.heart.fill"),
        DailyTip(title: "H.A.L.T.", content: "Antes de recaer, pregúntate: ¿Estás Hungry (hambriento), Angry (enojado), Lonely (solo) o Tired (cansado)? Atiende eso primero.", icon: "hand.raised.fill"),
        DailyTip(title: "Dopamina Detox", content: "El aburrimiento no es tu enemigo, es el estado natural de descanso de tu cerebro. Abrázalo.", icon: "battery.100"),
        DailyTip(title: "Tú controlas, no ellos", content: "La industria está diseñada para mantenerte enganchado. Cerrar la pestaña es un acto de rebeldía.", icon: "crown.fill"),
        DailyTip(title: "Sin Vergüenza", content: "Recaer es parte del proceso de aprendizaje, no un fracaso moral. Analiza qué pasó y sigue adelante.", icon: "arrow.up.heart.fill"),
        DailyTip(title: "Conexión Real", content: "La pantalla te ofrece píxeles. La vida te ofrece personas, texturas y emociones reales.", icon: "person.2.fill"),
        DailyTip(title: "El Urge Dura Poco", content: "Un impulso intenso dura promedio 15 minutos. Si puedes distraerte ese tiempo, la ola pasará.", icon: "clock.fill"),
        DailyTip(title: "Visualiza tu Futuro", content: "¿Cómo se ve la mejor versión de ti mismo/a en 6 meses? Esa persona te agradecerá lo que haces hoy.", icon: "star.fill"),
        DailyTip(title: "Ansiedad vs. Realidad", content: "A veces usamos el contenido para tapar ansiedad. Respirar profundo es más efectivo que cualquier video.", icon: "lungs.fill")
    ]
    
    func getRandomTip() -> DailyTip {
        return tips.randomElement()!
    }
}
