import SwiftUI

struct ContentView: View {
    @State private var selectedTab: TabItem? = .home
    @State private var showBasketball = false

    var body: some View {
        if showBasketball {
            BasketballView(onBack: { showBasketball = false })
        } else {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    HeaderView()

                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 8) {
                            FeaturedCardView()
                                .padding(.top, 16)

                            CarouselView(title: "Trending Now", cards: CardData.trending, onBasketballTap: { showBasketball = true })
                            CarouselView(title: "Live Events", cards: CardData.liveEvents, onBasketballTap: { showBasketball = true })

                            FeaturedCardView()

                            CarouselView(title: "Upcoming", cards: CardData.upcoming, onBasketballTap: { showBasketball = true })
                            CarouselView(title: "Basketball", cards: CardData.basketball, onBasketballTap: { showBasketball = true })
                            CarouselView(title: "Soccer", cards: CardData.soccer, onBasketballTap: { showBasketball = true })
                            CarouselView(title: "Tennis", cards: CardData.tennis, onBasketballTap: { showBasketball = true })
                            CarouselView(title: "Top Leagues", cards: CardData.topLeagues, onBasketballTap: { showBasketball = true })
                        }
                        .padding(.bottom, 20)
                    }
                    .background(.white)
                }

                FloatingTabBarView(selectedTab: $selectedTab)
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ContentView()
}
