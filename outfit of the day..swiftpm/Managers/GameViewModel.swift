import Foundation

class GameViewModel: ObservableObject {
    @Published var selectedItems: [ItemCategory: DressupItem] = [:]
    
    @Published var endingLines: [String] = []
    @Published var revealedLineCount: Int = 0
    
    func generateEnding() {
        let fragments: [String: String] = [
            "neutral": "You're here—that's what matters most.",
            "grace": "Today, you chose softness, even when it was hard.",
            "strength": "Today, despite the odds, you held yourself upright.",
            "freedom": "Today, you chose your own way.",
            
            "truth": "And you let yourself be real.",
            "acceptance": "And you will move gently with the day.",
            "tenderness": "And you still allowed yourself comfort.",
            
            "resolve": "With steady resolve, you're ready to move forward.",
            "effort": "You kept going, again and again.",
            "persistence": "Still, you kept going, again and again.",
            
            "memory": "All while carrying a little piece of the past.",
            "boundaries": "All while still making space for yourself.",
            "continuance": "All while moving through time, even if you didn’t feel it."
        ]
        
        let intro = "Let's take on the day, wherever you're headed."
        let outro = "The sun is shining. So, you step outside."
        
        let uniqueKeywords = Set(selectedItems.values.map { $0.keyword })
        let fragmentLines = uniqueKeywords.compactMap { fragments[$0] }
        
        self.endingLines = [intro] + fragmentLines + [outro]
        self.revealedLineCount = 0
    }
    
    func revealNextLine() {
        if revealedLineCount < endingLines.count {
            revealedLineCount += 1
        }
    }
    
    func selectItem(_ item: DressupItem) {
        selectedItems[item.category] = item
    }
    
    func resetSelectedItems() {
        selectedItems = [:]
    }
    
}
