import SwiftUI

struct ItemSwitcher: View {
    let items: [DressupItem]
    let label: String
    var onHoverItemChanged: (DressupItem) -> Void
    var onItemConfirmed: (DressupItem) -> Void

    
    @State private var currentIndex: Int = 0
    @State private var isConfirmed: Bool = false
    
    var body: some View {
        VStack(spacing: 5) {
            VStack(spacing: 3) {
                Text(label)
                    .font(Font.custom("Bitcount", size: 16))
                    .foregroundColor(Color(red: 59/255, green: 126/255, blue: 219/255))
                
                HStack() {
                    Button("←") {
                        currentIndex = (currentIndex - 1 + items.count) % items.count
                        isConfirmed = false
                        onHoverItemChanged(items[currentIndex])
                    }
                    .font(.system(size: 32))
                    
                    Spacer()
                    VStack {
                        Text(items[currentIndex].name)
                            .font(Font.custom("Bitcount", size: 16))
                            .foregroundColor(Color(red: 22/255, green: 24/255, blue: 31/255))
                        Text(items[currentIndex].description)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                            .font(Font.custom("Sono", size: 14))
                            .foregroundColor(Color(red: 22/255, green: 24/255, blue: 31/255))
                    }
                    Spacer()
                    Button("→") {
                        currentIndex = (currentIndex + 1) % items.count
                        isConfirmed = false
                        onHoverItemChanged(items[currentIndex])
                    }
                    .font(.system(size: 32))
                }
                .padding(.horizontal, 20)
                .frame(width: 500)
            }
            
            Button(isConfirmed ? "Selected ✓" : "Choose this") {
                isConfirmed = true
                onItemConfirmed(items[currentIndex])
            }
            .font(Font.custom("Bitcount", size: 24))
            .foregroundColor(isConfirmed ? Color.gray : Color(red: 59/255, green: 126/255, blue: 219/255))
            .disabled(isConfirmed)
            .onAppear {
                onHoverItemChanged(items[currentIndex])
            }
        }
        .padding()
    }
}
