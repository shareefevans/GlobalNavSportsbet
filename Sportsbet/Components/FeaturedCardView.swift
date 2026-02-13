import SwiftUI

struct FeaturedCardView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color(red: 219/255, green: 230/255, blue: 240/255))
            .frame(height: 200)
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 8) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 237/255, green: 243/255, blue: 247/255))
                        .frame(width: 140, height: 14)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 237/255, green: 243/255, blue: 247/255))
                        .frame(width: 90, height: 10)
                }
                .padding(20)
            }
            .padding(.horizontal)
    }
}

#Preview {
    FeaturedCardView()
}
