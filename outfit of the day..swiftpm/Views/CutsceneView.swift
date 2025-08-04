import SwiftUI

struct CutsceneView: View {
    var onContinue: () -> Void
    
    @State private var stage: Int = 0
    @State private var showPrompt: Bool = false
    @State private var showContinueButton: Bool = false
    
    var body: some View {
        ZStack {
            if (stage >= 3) {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 33/255, green: 52/255, blue: 128/255),
                        Color(red: 85/255, green: 133/255, blue: 201/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                    )
            } else if (stage>=2) {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 22/255, green: 23/255, blue: 46/255),
                        Color(red: 33/255, green: 52/255, blue: 128/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            } else {
                Color(red: 22/255, green: 23/255, blue: 46/255)
            }
            
            if showContinueButton {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 99/255, green: 164/255, blue: 255/255), 
                        Color(red: 171/255, green: 220/255, blue: 255/255)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            
            VStack(spacing: 24) {
                Group {
                    if stage >= 1 {
                        Text("Good morning.")
                            .font(Font.custom("Bitcount", size: 36))
                            .animation(.easeOut(duration: 2).delay(1), value: true)
                            .transition(.opacity)
                    }
                    
                    if stage >= 2 {
                        Image("Cutscene1")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 300)
                            .overlay(
                                RoundedRectangle(cornerRadius: 0)
                                    .stroke(Color.white, lineWidth: 5)
                            )
                            .animation(.easeOut(duration: 2).delay(1), value: true)
                            .transition(.opacity)
                    }
                    
                    if stage >= 3 {
                        Text("The sun is shining.\nYou haven't gone out in a long while.\n\nYou decide that changes today.")
                            .font(Font.custom("Sono", size: 18))
                            .foregroundColor(
                                !showContinueButton ? 
                        Color.white: Color(red: 59/255, green: 126/255, blue: 219/255))
                            .fontWeight(.medium)
                            .multilineTextAlignment(.center)
                            .animation(.easeOut(duration: 2).delay(1), value: true)
                            .transition(.opacity)
                    }
                }
                .animation(.easeInOut(duration: 1), value: stage)
                
                if showPrompt && stage < 3 {
                    Text("Tap anywhere to continue")
                        .font(Font.custom("Sono", size: 14))
                        .fontWeight(.medium)
                        .font(.footnote)
                        .foregroundColor(.white)
                        .transition(.opacity)
                        .opacity(0.8)
                }
                
                if showContinueButton {
                    Button("Continue") {
                        onContinue()
                    }
                    .font(Font.custom("Sono", size: 24))
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color(red: 59/255, green: 126/255, blue: 219/255))
                    .transition(.opacity)
                }
            }
            .padding()
        }
        .onTapGesture {
            if stage < 3 {
                withAnimation(.easeInOut(duration: 1)) {
                    stage += 1
                    showPrompt = false
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    withAnimation {
                        showPrompt = stage < 3
                    }
                }
            } else if stage == 3 {
                withAnimation(.easeInOut(duration: 1)) {
                    showContinueButton = true
                    showPrompt = false
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 1.0)) {
                    stage = 1
                    showPrompt = true
                }
            }
        }
    }
}
