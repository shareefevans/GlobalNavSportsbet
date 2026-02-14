import SwiftUI

struct BasketballView: View {
    var onBack: (() -> Void)? = nil
    @State private var selectedTab: TabItem? = nil
    @State private var showGameDetail = false

    private let titleColor = Color(red: 1/255, green: 28/255, blue: 50/255)

    var body: some View {
        if showGameDetail {
            GameDetailView(onBack: { showGameDetail = false })
        } else {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    HeaderView(showBack: true) {
                        onBack?()
                    }

                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 8) {
                            // Page title
                            HStack(spacing: 8) {
                                Image(systemName: "basketball.fill")
                                    .font(.system(size: 16))
                                    .foregroundStyle(titleColor)
                                Text("NBA")
                                    .font(.default)
                                    .fontWeight(.bold)
                                    .foregroundStyle(titleColor)
                            }
                            .padding(.horizontal)
                            .padding(.top, 16)
                            .padding(.bottom, 4)

                            // Video highlights carousel
                            VStack(alignment: .leading, spacing: 14) {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 8) {
                                        ForEach(CardData.nba) { card in
                                            VideoCardView(card: card)
                                                .onTapGesture { showGameDetail = true }
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                            }

                            CarouselView(title: "Upcoming Games", cards: CardData.basketball, onBasketballTap: { showGameDetail = true })
                            CarouselView(title: "Live Now", cards: CardData.nba, onBasketballTap: { showGameDetail = true })
                            CarouselView(title: "Live Now", cards: CardData.nba, onBasketballTap: { showGameDetail = true })
                            CarouselView(title: "Live Now", cards: CardData.nba, onBasketballTap: { showGameDetail = true })
                            CarouselView(title: "Live Now", cards: CardData.nba, onBasketballTap: { showGameDetail = true })
                            CarouselView(title: "Live Now", cards: CardData.nba, onBasketballTap: { showGameDetail = true })
                        }
                        .padding(.bottom, 100)
                    }
                    .background(.white)
                }

                FloatingTabBarView(selectedTab: $selectedTab, context: .sport)
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    BasketballView()
}
