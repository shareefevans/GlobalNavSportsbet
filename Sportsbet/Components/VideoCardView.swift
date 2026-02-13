import SwiftUI

struct VideoCardView: View {
    let card: CardData

    private let cardBg = Color(red: 219/255, green: 230/255, blue: 240/255)
    private let iconColor = Color(red: 1/255, green: 28/255, blue: 50/255)

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 10) {
                Image(systemName: card.sport.icon)
                    .font(.system(size: 16))
                    .foregroundStyle(iconColor.opacity(0.4))

                Spacer()

                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(red: 237/255, green: 243/255, blue: 247/255))
                    .frame(width: 70, height: 10)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "play.circle.fill")
                .font(.system(size: 32))
                .foregroundStyle(iconColor.opacity(0.3))
        }
        .frame(width: 180, height: 110)
        .background(cardBg)
        .cornerRadius(16)
    }
}

#Preview {
    VideoCardView(card: CardData.nba[0])
}
