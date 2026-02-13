import SwiftUI

enum Sport: String {
    case basketball
    case soccer
    case tennis
    case football
    case cricket
    case boxing
    case mma
    case racing
    case thoroughbreds
    case afl
    case nrl

    var icon: String {
        switch self {
        case .basketball: return "basketball.fill"
        case .soccer: return "soccerball"
        case .tennis: return "tennis.racket"
        case .football: return "football.fill"
        case .cricket: return "cricket.ball.fill"
        case .boxing: return "figure.boxing"
        case .mma: return "figure.martial.arts"
        case .racing: return "flag.checkered"
        case .thoroughbreds: return "hare.fill"
        case .afl: return "sportscourt.fill"
        case .nrl: return "figure.rugby"
        }
    }
}

struct CardData: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let detail: String
    let sport: Sport
}

extension CardData {
    static let trending: [CardData] = [
        CardData(title: "Lakers vs Celtics", subtitle: "NBA", detail: "Live - Q3 4:22", sport: .basketball),
        CardData(title: "Man Utd vs Arsenal", subtitle: "NBA", detail: "Tomorrow 8:00 PM", sport: .basketball),
        CardData(title: "Djokovic vs Alcaraz", subtitle: "NBA", detail: "In 2 hours", sport: .basketball),
        CardData(title: "Chiefs vs Eagles", subtitle: "NBA", detail: "Sunday 6:30 PM", sport: .basketball),
        CardData(title: "PSG vs Bayern", subtitle: "NBA", detail: "Wed 9:00 PM", sport: .soccer),
    ]

    static let liveEvents: [CardData] = [
        CardData(title: "Warriors vs Bucks", subtitle: "La Liga", detail: "Live - Q1 8:45", sport: .football),
        CardData(title: "Real Madrid vs Barca", subtitle: "La Liga", detail: "Live - 62'", sport: .football),
        CardData(title: "Aus vs India", subtitle: "La Liga", detail: "Live - 14th Over", sport: .football),
        CardData(title: "Tyson vs Paul", subtitle: "La Liga", detail: "Live - Round 5", sport: .football),
    ]

    static let upcoming: [CardData] = [
        CardData(title: "Super Bowl LXII", subtitle: "NFL", detail: "Feb 18 - 6:30 PM", sport: .soccer),
        CardData(title: "Liverpool vs Chelsea", subtitle: "Premier League", detail: "Sat 3:00 PM", sport: .soccer),
        CardData(title: "Nets vs Heat", subtitle: "NBA", detail: "Fri 7:30 PM", sport: .soccer),
        CardData(title: "F1 Bahrain GP", subtitle: "Formula 1", detail: "Mar 2 - 3:00 PM", sport: .soccer),
    ]

    static let basketball: [CardData] = [
        CardData(title: "Lakers vs Celtics", subtitle: "NBA", detail: "Live - Q3 4:22", sport: .basketball),
        CardData(title: "Warriors vs Bucks", subtitle: "NBA", detail: "Live - Q1 8:45", sport: .basketball),
        CardData(title: "Nets vs Heat", subtitle: "NBA", detail: "Fri 7:30 PM", sport: .basketball),
        CardData(title: "Suns vs Nuggets", subtitle: "NBA", detail: "Sat 9:00 PM", sport: .basketball),
        CardData(title: "76ers vs Knicks", subtitle: "NBA", detail: "Sun 1:00 PM", sport: .basketball),
    ]

    static let soccer: [CardData] = [
        CardData(title: "Man Utd vs Arsenal", subtitle: "Premier League", detail: "Tomorrow 8:00 PM", sport: .soccer),
        CardData(title: "Real Madrid vs Barca", subtitle: "La Liga", detail: "Sat 3:00 PM", sport: .soccer),
        CardData(title: "PSG vs Bayern", subtitle: "Champions League", detail: "Wed 9:00 PM", sport: .soccer),
        CardData(title: "Liverpool vs Chelsea", subtitle: "Premier League", detail: "Sat 3:00 PM", sport: .soccer),
        CardData(title: "Inter vs Juventus", subtitle: "Serie A", detail: "Sun 2:45 PM", sport: .soccer),
    ]

    static let tennis: [CardData] = [
        CardData(title: "Djokovic vs Alcaraz", subtitle: "ATP Finals", detail: "In 2 hours", sport: .tennis),
        CardData(title: "Sinner vs Medvedev", subtitle: "ATP Finals", detail: "Tomorrow 4:00 PM", sport: .tennis),
        CardData(title: "Swiatek vs Sabalenka", subtitle: "WTA Finals", detail: "Fri 6:00 PM", sport: .tennis),
        CardData(title: "Rune vs Zverev", subtitle: "ATP 500", detail: "Sat 1:00 PM", sport: .tennis),
    ]

    static let thoroughbreds: [CardData] = [
        CardData(title: "Race 1 Flemington", subtitle: "VIC", detail: "2:30 PM", sport: .thoroughbreds),
        CardData(title: "Race 3 Randwick", subtitle: "NSW", detail: "3:15 PM", sport: .thoroughbreds),
        CardData(title: "Race 5 Eagle Farm", subtitle: "QLD", detail: "4:00 PM", sport: .thoroughbreds),
        CardData(title: "Race 7 Caulfield", subtitle: "VIC", detail: "5:10 PM", sport: .thoroughbreds),
    ]

    static let afl: [CardData] = [
        CardData(title: "Collingwood vs Carlton", subtitle: "AFL", detail: "Fri 7:50 PM", sport: .afl),
        CardData(title: "Richmond vs Essendon", subtitle: "AFL", detail: "Sat 1:45 PM", sport: .afl),
        CardData(title: "Sydney vs GWS", subtitle: "AFL", detail: "Sat 4:35 PM", sport: .afl),
        CardData(title: "Brisbane vs Geelong", subtitle: "AFL", detail: "Sun 3:20 PM", sport: .afl),
    ]

    static let nba: [CardData] = [
        CardData(title: "Lakers vs Celtics", subtitle: "NBA", detail: "Live - Q3 4:22", sport: .basketball),
        CardData(title: "Warriors vs Bucks", subtitle: "NBA", detail: "Live - Q1 8:45", sport: .basketball),
        CardData(title: "Nets vs Heat", subtitle: "NBA", detail: "Fri 7:30 PM", sport: .basketball),
        CardData(title: "Suns vs Nuggets", subtitle: "NBA", detail: "Sat 9:00 PM", sport: .basketball),
    ]

    static let nrl: [CardData] = [
        CardData(title: "Penrith vs Melbourne", subtitle: "NRL", detail: "Thu 8:00 PM", sport: .nrl),
        CardData(title: "Roosters vs Rabbitohs", subtitle: "NRL", detail: "Fri 7:55 PM", sport: .nrl),
        CardData(title: "Broncos vs Cowboys", subtitle: "NRL", detail: "Sat 5:30 PM", sport: .nrl),
        CardData(title: "Sharks vs Eels", subtitle: "NRL", detail: "Sun 4:05 PM", sport: .nrl),
    ]

    static let topLeagues: [CardData] = [
        CardData(title: "Premier League", subtitle: "England", detail: "38 events", sport: .mma),
        CardData(title: "NBA", subtitle: "Basketball", detail: "24 events", sport: .mma),
        CardData(title: "NFL", subtitle: "American Football", detail: "16 events", sport: .mma),
        CardData(title: "UFC 310", subtitle: "MMA", detail: "12 fights", sport: .mma),
        CardData(title: "ATP Tour", subtitle: "Tennis", detail: "8 events", sport: .mma),
    ]
}

struct CardView: View {
    let card: CardData

    private let placeholder = Color(red: 237/255, green: 243/255, blue: 247/255)
    private let iconColor = Color(red: 1/255, green: 28/255, blue: 50/255)

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: card.sport.icon)
                .font(.system(size: 16))
                .foregroundStyle(iconColor.opacity(0.4))

            RoundedRectangle(cornerRadius: 4)
                .fill(placeholder)
                .frame(width: 140, height: 12)

            Spacer()

            RoundedRectangle(cornerRadius: 4)
                .fill(placeholder)
                .frame(width: 70, height: 10)
        }
        .padding(.horizontal, 16)
        .padding(.vertical,16)
        .frame(width: 180, height: 110)
        .background(Color(red: 219/255, green: 230/255, blue: 240/255))
        .cornerRadius(16)
    }
}

#Preview {
    CardView(card: CardData.trending[0])
        .preferredColorScheme(.dark)
}
