import SwiftUI

struct FavoritesModal: View {
    private let bgColor = Color(red: 1/255, green: 28/255, blue: 50/255)

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // Drag indicator
                HStack {
                    Spacer()
                    RoundedRectangle(cornerRadius: 3)
                        .fill(.white.opacity(0.3))
                        .frame(width: 40, height: 5)
                    Spacer()
                }
                .padding(.top, 12)
                
                FavoritesSection(title: "AFL", sport: .afl, cards: CardData.afl)
                FavoritesSection(title: "NBA", sport: .basketball, cards: CardData.nba)
                FavoritesSection(title: "NRL", sport: .nrl, cards: CardData.nrl)
            }
            .padding(.bottom, 16)
        }
        .frame(maxHeight: 485)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(bgColor)
                .shadow(color: .black.opacity(0.25), radius: 20, x: 0, y: 8)
        )
        .padding(.horizontal, 16)
    }
}

struct FavoritesSection: View {
    let title: String
    let sport: Sport
    let cards: [CardData]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: sport.icon)
                    .font(.system(size: 14))
                    .foregroundStyle(Color(red: 1/255, green: 28/255, blue: 50/255))
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color(red: 1/255, green: 28/255, blue: 50/255))
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color(red: 1/255, green: 28/255, blue: 50/255).opacity(0.4))
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(cards) { card in
                        CardView(card: card)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.gray.ignoresSafeArea()
        VStack {
            Spacer()
            FavoritesModal()
        }
    }
}
