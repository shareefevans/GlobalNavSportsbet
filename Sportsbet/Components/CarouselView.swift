import SwiftUI

struct CarouselView: View {
    let title: String
    let cards: [CardData]
    var onBasketballTap: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(cards) { card in
                        if card.sport == .basketball {
                            CardView(card: card)
                                .onTapGesture {
                                    onBasketballTap?()
                                }
                        } else {
                            CardView(card: card)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    CarouselView(title: "Trending", cards: CardData.trending)
        .background(Color.black)
        .preferredColorScheme(.dark)
}
