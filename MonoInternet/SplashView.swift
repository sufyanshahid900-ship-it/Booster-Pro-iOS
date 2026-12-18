import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color.monoBg.ignoresSafeArea()
            VStack(spacing: 18) {
                ZStack {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(LinearGradient(colors: [.monoAccent2, .monoAccentDk],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.monoOnAccent)
                }
                .frame(width: 84, height: 84)

                Text("Booster Pro")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.white)
                Text("Internet Booster")
                    .font(.system(size: 14))
                    .foregroundColor(.monoMuted)
            }
            .padding(24)
        }
    }
}
