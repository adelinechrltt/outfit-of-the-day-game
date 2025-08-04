import SwiftUI

struct OutfitSceneView: View {
    var playEntranceAnimation: Bool = false
    var playExitAnimation: Bool = false

    
    let firstItems: [DressupItem]
    let firstLabel: String
    
    let secondItems: [DressupItem]
    let secondLabel: String
    
    var onNext: () -> Void
    
    @State private var selectedFirstItem: DressupItem?
    @State private var selectedSecondItem: DressupItem?
    @State private var isFirstConfirmed = false
    @State private var isSecondConfirmed = false
    @State private var animateIn = false
    @State private var animateOut = false
    
    @EnvironmentObject var GVM: GameViewModel
    
    var body: some View {
        ZStack {
            Color(red: 221/255, green: 228/255, blue: 237/255)
            VStack(spacing: 20) {
                Spacer()
                
                VStack(spacing: 3) {
                    Text("What will you wear?")
                        .font(Font.custom("Bitcount", size: 36))
                        .foregroundColor(Color(red: 59/255, green: 126/255, blue: 219/255))
                    Text("And where are you headed?")
                        .font(Font.custom("Sono", size: 18))
                        .fontWeight(.medium)
                        .foregroundColor(Color(red: 99/255, green: 164/255, blue: 255/255))
                }
                
                ItemSwitcher(
                    items: firstItems,
                    label: firstLabel,
                    onHoverItemChanged: { hovered in
                        selectedFirstItem = hovered
                    },
                    onItemConfirmed: { selected in
                        selectedFirstItem = selected
                        isFirstConfirmed = true
                    }
                )
                
                Spacer()
                
                ZStack {
                    Image("BaseSprite")
                    
                    if let shoes = (selectedFirstItem?.category == .shoes ? selectedFirstItem : selectedSecondItem?.category == .shoes ? selectedSecondItem : nil)
                        ?? GVM.selectedItems[.shoes] {
                        Image("\(shoes.imageName)")
                    }
                    
                    if let pants = (selectedFirstItem?.category == .pants ? selectedFirstItem : selectedSecondItem?.category == .pants ? selectedSecondItem : nil)
                        ?? GVM.selectedItems[.pants] {
                        Image("\(pants.imageName)")
                    }
                    
                    if let top = (selectedFirstItem?.category == .top ? selectedFirstItem : selectedSecondItem?.category == .top ? selectedSecondItem : nil)
                        ?? GVM.selectedItems[.top] {
                        Image("\(top.imageName)")
                    }
                    
                    if let accessory = (selectedFirstItem?.category == .accessory ? selectedFirstItem : selectedSecondItem?.category == .accessory ? selectedSecondItem : nil)
                        ?? GVM.selectedItems[.accessory] {
                        Image("\(accessory.imageName)")
                    }
                }
                .frame(width: 160, height: 200)
                .padding()
                
                Spacer() 
                // Second category
                ItemSwitcher(
                    items: secondItems,
                    label: secondLabel,
                    onHoverItemChanged: { hovered in
                        selectedSecondItem = hovered
                    },
                    onItemConfirmed: { selected in
                        selectedSecondItem = selected
                        isSecondConfirmed = true
                    }
                )
                
                if isFirstConfirmed && isSecondConfirmed {
                    Button("Next") {
                        if let item1 = selectedFirstItem {
                            GVM.selectItem(item1)
                        }
                        if let item2 = selectedSecondItem {
                            GVM.selectItem(item2)
                        }
                        onNext()
                    }
                    .font(Font.custom("Bitcount", size: 24))
                    .foregroundColor(Color(red: 59/255, green: 126/255, blue: 219/255))
                }
                
                Spacer()
            }            
            //        .onChange(of: selectedFirstItem) { newValue in
            //            print("Selected items changed:", newValue)
            //        }
            
        }
    }
    
}
