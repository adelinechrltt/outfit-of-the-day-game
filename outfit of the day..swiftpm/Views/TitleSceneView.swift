import SwiftUI

struct TitleScreenView: View {
    @State private var floatUp = false
    @State private var fadeIn = false
    
    var onStart: () -> Void
    var body: some View {
        ZStack{
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 99/255, green: 164/255, blue: 255/255), 
                    Color(red: 171/255, green: 220/255, blue: 255/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            VStack(spacing: 20) {
                Image("Cutscene0")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .overlay(
                        RoundedRectangle(cornerRadius: 0)
                            .stroke(Color.white, lineWidth: 5)
                    )
                    .opacity(fadeIn ? 1 : 0)
                    .offset(y: floatUp ? -5 : 5)
                    .animation(.easeOut(duration: 1.5), value: fadeIn)
                
                VStack(spacing: 5){
                    Text("pick your")
                        .font(Font.custom("Sono", size: 36))
                        .fontWeight(.medium)
                        .foregroundColor(Color(red: 59/255, green: 126/255, blue: 219/255))
                    Text("outfit of the day.")
                        .font(Font.custom("Bitcount", size: 60))
                }
                .opacity(fadeIn ? 1 : 0)
                .offset(y: floatUp ? -5 : 5)
                .animation(.easeOut(duration: 1.5), value: fadeIn)
                .padding()
                
                Button("Start") {
                    onStart()
                }
                .font(Font.custom("Sono", size: 24))
                .fontWeight(.medium)
                .foregroundColor(.white)
                .padding()
                .background(Color(red: 59/255, green: 126/255, blue: 219/255))
                .opacity(fadeIn ? 1 : 0)
                .animation(.easeOut(duration: 2).delay(1), value: fadeIn)
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onAppear {
                floatUp = true
                fadeIn = true
            }
        }
    }
}
