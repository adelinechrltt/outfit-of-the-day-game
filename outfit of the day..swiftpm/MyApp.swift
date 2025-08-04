import SwiftUI

@main
struct MyApp: App {
    @StateObject private var GVM = GameViewModel()
    @StateObject private var sceneManager: SceneStateManager
    
    init() {
        let gameVM = GameViewModel()
        _sceneManager = StateObject(wrappedValue: SceneStateManager(gameViewModel: gameVM))
        _GVM = StateObject(wrappedValue: gameVM)
        registerFonts()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(GVM)
                .environmentObject(sceneManager)
        }
    }
    
    func registerFonts() {
        if let bitcountURL = Bundle.main.url(
            forResource: "Bitcount",
            withExtension: "ttf"
        ) {
            CTFontManagerRegisterFontsForURL(bitcountURL as CFURL, CTFontManagerScope.process, nil)
        }
        
        if let sonoURL = Bundle.main.url(
            forResource: "Sono",
            withExtension: "ttf"
        ) {
            CTFontManagerRegisterFontsForURL(sonoURL as CFURL, CTFontManagerScope.process, nil)
        }
    }
}
