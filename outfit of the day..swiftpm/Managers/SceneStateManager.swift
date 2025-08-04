import SwiftUI

enum GameScene {
    case title
    case cutscene
    case dressup1
    case dressup2
    case ending
}

class SceneStateManager: ObservableObject {
    private var GVM: GameViewModel
    @Published var currentScene: GameScene = .title
    
    init(gameViewModel: GameViewModel) {
        self.GVM = gameViewModel
    }
    
    func goToNextScene() {
        switch currentScene {
        case .title:
            currentScene = .cutscene
        case .cutscene:
            currentScene = .dressup1
        case .dressup1:
            currentScene = .dressup2
        case .dressup2:
            GVM.generateEnding()
            currentScene = .ending
        case .ending:
            break
        }
    }
    
    func resetGame() {
        currentScene = .title
    }
}
