import SwiftUI
import Foundation

enum ItemCategory {
    case accessory, top, pants, shoes
}

struct DressupItem: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let description: String
    let keyword: String
    let category: ItemCategory
    
    var imageName: String {
        name.replacingOccurrences(of: " ", with: "_").lowercased()
    }
}

