import SwiftUI
import CoreText
import Subsonic

enum GameState {
    case title
    case cutscene
    case dressup1
    case dressup2
    case ending
}

struct ContentView: View {
    @EnvironmentObject private var sceneManager: SceneStateManager
    @State private var endingText: String = ""
    
    var body: some View {
        ZStack {
            switch sceneManager.currentScene {
            case .title:
                TitleScreenView {
                    sceneManager.goToNextScene()
                }
                
            case .cutscene:
                CutsceneView {
                    sceneManager.goToNextScene()
                }
                
            case .dressup1:
                OutfitSceneView(
                    firstItems: seededTop, 
                    firstLabel: "Tops", 
                    secondItems: seededPants, 
                    secondLabel: "Pants", 
                    onNext: sceneManager.goToNextScene
                )
                
            case .dressup2:
                OutfitSceneView(
                    firstItems: seededAccessories, 
                    firstLabel: "Accessories", 
                    secondItems: seededShoes, 
                    secondLabel: "Shoes", 
                    onNext: sceneManager.goToNextScene
                )
                
            case .ending:
                EndingSceneView()
                
            default: 
                Text("Hello World")
            }
        }
        .onAppear {
            #if targetEnvironment(simulator)
            // likely editing or previewing
            #else
            play(sound: "Soft-Piano-Music.mp3")
            #endif
        }
    }
}
