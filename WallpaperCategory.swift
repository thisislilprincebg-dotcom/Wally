import Foundation

enum WallpaperCategory: String, Codable, CaseIterable, Identifiable {
    case calcio, cantanti, celebrita, cartoni, paesaggi, astratti, trid
    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .calcio: return "Calcio"
        case .cantanti: return "Cantanti"
        case .celebrita: return "Celebrità"
        case .cartoni: return "Cartoni"
        case .paesaggi: return "Paesaggi"
        case .astratti: return "Astratti"
        case .trid: return "3D"
        }
    }
}
