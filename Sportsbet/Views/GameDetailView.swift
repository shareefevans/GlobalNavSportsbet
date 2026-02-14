import SwiftUI

private enum GameTab: String, CaseIterable {
    case match = "Match"
    case player = "Player"
    case sgms = "SGMs"
    case novelties = "Novelties"
}

struct GameDetailView: View {
    var onBack: (() -> Void)? = nil
    @State private var selectedTab: TabItem? = .user
    @State private var selectedGameTab: GameTab = .match

    private let titleColor = Color(red: 1/255, green: 28/255, blue: 50/255)
    private let cardBackground = Color(red: 219/255, green: 230/255, blue: 240/255)

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 0) {
                HeaderView(showBack: true) {
                    onBack?()
                }

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        // Match title
                        Text("Denver Nuggets V Los Angeles Lakers")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(titleColor)
                            .padding(.horizontal)
                            .padding(.top, 16)

                        // Large video card
                        ZStack {
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(cardBackground)

                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(titleColor.opacity(0.4))
                        }
                        .frame(height: 220)
                        .padding(.horizontal)

                        // Game tabs
                        HStack(spacing: 0) {
                            ForEach(GameTab.allCases, id: \.self) { tab in
                                Button {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                        selectedGameTab = tab
                                    }
                                } label: {
                                    Text(tab.rawValue)
                                        .font(.system(size: 14, weight: selectedGameTab == tab ? .bold : .semibold))
                                        .foregroundStyle(selectedGameTab == tab ? .white : titleColor.opacity(0.25))
                                        .padding(.vertical, 10)
                                        .frame(maxWidth: .infinity)
                                        .background {
                                            if selectedGameTab == tab {
                                                RoundedRectangle(cornerRadius: 100, style: .continuous)
                                                    .fill(titleColor)
                                            }
                                        }
                                }
                            }
                        }
                        .padding(.horizontal)

                        // Placeholder cards
                        VStack(spacing: 8) {
                            ForEach(0..<6, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(cardBackground)
                                    .frame(height: 100)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 100)
                }
                .background(.white)
            }

            FloatingTabBarView(selectedTab: $selectedTab, context: .gameDetail)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    GameDetailView()
}
