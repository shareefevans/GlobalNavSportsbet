import SwiftUI

struct HeaderView: View {
    var showBack: Bool = false
    var onBack: (() -> Void)? = nil

    private let headerColor = Color(red: 1/255, green: 28/255, blue: 50/255)

    var body: some View {
        HStack {
            HStack(spacing: 8) {
                if showBack {
                    Button {
                        onBack?()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                Capsule(style: .continuous)
                                    .fill(.white.opacity(0.15))
                            )
                    }
                }

                Text("Sb.")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
            }

            Spacer()

            HStack(spacing: 8) {
                Button {} label: {
                    Text("$0.00")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            Capsule(style: .continuous)
                                .fill(.white.opacity(0.15))
                        )
                }

                Button {} label: {
                    Image(systemName: "person.circle")
                        .font(.system(size: 16))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            Capsule(style: .continuous)
                                .fill(.white.opacity(0.15))
                        )
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(headerColor)
    }
}

#Preview {
    VStack(spacing: 0) {
        HeaderView()
        HeaderView(showBack: true)
    }
}
