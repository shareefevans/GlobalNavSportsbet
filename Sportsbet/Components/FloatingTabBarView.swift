import SwiftUI

enum TabItem: String, CaseIterable {
    case search
    case home
    case heart
    case user
    case money

    var icon: String {
        switch self {
        case .search: return "sparkle.magnifyingglass"
        case .home: return "house.circle.fill"
        case .heart: return "heart.fill"
        case .user: return "person.2.fill"
        case .money: return "dollarsign.circle.fill"
        }
    }

    var label: String {
        switch self {
        case .search: return "Ai Search"
        case .home: return "Home"
        case .heart: return "Favorites"
        case .user: return "Socials"
        case .money: return "My Bets"
        }
    }
}

enum TabBarContext {
    case home
    case sport
    case gameDetail

    func icon(for tab: TabItem) -> String {
        switch self {
        case .home:
            return tab.icon
        case .sport:
            switch tab {
            case .home: return "star.hexagon.fill"
            case .heart: return "play.circle.fill"
            default: return tab.icon
            }
        case .gameDetail:
            switch tab {
            case .home: return "message.circle"
            case .heart: return "sportscourt.circle"
            case .user: return "newspaper.circle"
            default: return tab.icon
            }
        }
    }

    func label(for tab: TabItem) -> String {
        switch self {
        case .home:
            return tab.label
        case .sport:
            switch tab {
            case .home: return "Promo"
            case .heart: return "Live"
            default: return tab.label
            }
        case .gameDetail:
            switch tab {
            case .home: return "Chat"
            case .heart: return "Lineup"
            case .user: return "Markets"
            default: return tab.label
            }
        }
    }
}

struct FloatingTabBarView: View {
    @Binding var selectedTab: TabItem?
    var context: TabBarContext = .home
    @Namespace private var highlight

    private var isExpanded: Bool {
        selectedTab == .heart && context == .home
    }

    private let accentColor = Color(red: 1/255, green: 28/255, blue: 50/255)
    private let mainTabs: [TabItem] = [.home, .heart, .user]

    var body: some View {
        VStack(spacing: 16) {
            // Expandable favorites content
            if isExpanded {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        // Drag indicator
                        HStack {
                            Spacer()
                            RoundedRectangle(cornerRadius: 3)
                                .fill(accentColor.opacity(0.3))
                                .frame(width: 40, height: 5)
                            Spacer()
                        }
                        .padding(.top, 12)

                        FavoritesSection(title: "AFL", sport: .afl, cards: CardData.afl)
                        FavoritesSection(title: "NBA", sport: .basketball, cards: CardData.nba)
                        FavoritesSection(title: "NRL", sport: .nrl, cards: CardData.nrl)
                    }
                    .padding(.bottom, 12)
                }
                .frame(maxHeight: 420)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            // Tab row: search + main nav + my bets
            HStack(spacing: 8) {
                // Search button
                sideButton(for: .search)

                // Main nav bar
                HStack(spacing: 0) {
                    ForEach(mainTabs, id: \.self) { tab in
                        let isSelected = selectedTab == tab

                        Button {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.78)) {
                                if selectedTab == tab {
                                    selectedTab = nil
                                } else {
                                    selectedTab = tab
                                }
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: context.icon(for: tab))
                                    .font(.system(size: 18, weight: .medium))
                                    .contentTransition(.symbolEffect(.replace))

                                if isSelected {
                                    Text(context.label(for: tab))
                                        .font(.system(size: 14, weight: .semibold))
                                        .lineLimit(1)
                                        .transition(.blurReplace)
                                }
                            }
                            .foregroundStyle(isSelected ? (tab == .heart && context == .home ? .red : accentColor) : accentColor.opacity(0.65))
                            .padding(.horizontal, isSelected ? 16 : 14)
                            .padding(.vertical, 10)
                            .background {
                                if isSelected {
                                    Capsule(style: .continuous)
                                        .fill(.gray.opacity(0.15))
                                        .matchedGeometryEffect(id: "tab", in: highlight)
                                }
                            }
                        }
                    }
                }
                .padding(6)
                .frame(minWidth: 220)
                .clipShape(Capsule(style: .continuous))
                .glassEffect(.clear, in: Capsule(style: .continuous))

                // My Bets button
                sideButton(for: .money)
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 24)
    }

    private func sideButton(for tab: TabItem) -> some View {
        Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.78)) {
                if selectedTab == tab {
                    selectedTab = nil
                } else {
                    selectedTab = tab
                }
            }
        } label: {
            Image(systemName: context.icon(for: tab))
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(selectedTab == tab ? accentColor : accentColor.opacity(0.65))
                .frame(width: 48, height: 48)
        }
        .clipShape(Circle())
        .glassEffect(.clear, in: Circle())
    }
}

#Preview {
    ZStack {
        Color.white.ignoresSafeArea()
        VStack {
            Spacer()
            FloatingTabBarView(selectedTab: .constant(.heart))
        }
    }
}
