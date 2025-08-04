import SwiftUI

struct EndingSceneView: View {
    @EnvironmentObject var SSM: SceneStateManager
    @EnvironmentObject var GVM: GameViewModel
    
    @State private var animatedIndices: Set<Int> = []
    @State private var showPlayAgainButton = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 99/255, green: 164/255, blue: 255/255), 
                    Color(red: 171/255, green: 220/255, blue: 255/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            
            VStack(spacing: 20) {
                ForEach(Array(GVM.endingLines.prefix(GVM.revealedLineCount).enumerated()), id: \.offset) { index, line in
                    let isIntro = line == "Let's take on the day, wherever you're headed."
                    let isOutro = line == "The sun is shining. So, you step outside."
                    
                    let font: Font = {
                        if isIntro || isOutro {
                            return Font.custom("Bitcount", size: 32)
                        } else {
                            return Font.custom("Sono", size: 18)
                        }
                    }()
                    
                    if isOutro {
                        Image("Cutscene2") 
                            .resizable()
                            .scaledToFit()
                            .frame(height: 300)
                            .overlay(
                                RoundedRectangle(cornerRadius: 0)
                                    .stroke(Color.white, lineWidth: 5)
                            )
                            .opacity(animatedIndices.contains(index) ? 1 : 0)
                            .offset(y: animatedIndices.contains(index) ? -5 : 10)
                            .animation(.easeOut(duration: 0.6), value: animatedIndices)
                    }
                    
                    Text(line)
                        .font(font)
                        .fontWeight(isIntro ? .regular : isOutro ? .regular : .medium)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .foregroundColor(isIntro ? 
                                         Color(red: 15/255, green: 50/255, blue: 112/255) : isOutro ? .blue : .primary)
                        .opacity(animatedIndices.contains(index) ? 1 : 0)
                        .offset(y: animatedIndices.contains(index) ? -5 : 10)
                        .animation(.easeOut(duration: 0.6), value: animatedIndices)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05 * Double(index)) {
                                animatedIndices.insert(index)
                            }
                        }
                }
                
                if showPlayAgainButton {
                    Button("Play again") {
                        SSM.resetGame()
                        GVM.resetSelectedItems()
                    }
                    .font(Font.custom("Sono", size: 24))
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color(red: 59/255, green: 126/255, blue: 219/255))
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
        }
        .onTapGesture {
            GVM.revealNextLine()
        }
        .onAppear {
            if GVM.endingLines.isEmpty {
                GVM.generateEnding()
            }
            
            if GVM.revealedLineCount == 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    GVM.revealNextLine()
                }
            }
        }
        .onChange(of: GVM.revealedLineCount) { newCount in
            if newCount == GVM.endingLines.count {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    withAnimation {
                        showPlayAgainButton = true
                    }
                }
            }
        }
    }
}
