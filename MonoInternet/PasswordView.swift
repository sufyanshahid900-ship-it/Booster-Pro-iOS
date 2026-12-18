import SwiftUI

/// Activation screen. The code is verified online (see License): one code works on
/// one device only. The URLs are delivered by the server, never stored in the app.
struct PasswordView: View {
    var onUnlock: () -> Void

    @State private var entry = ""
    @State private var message = ""
    @State private var busy = false

    var body: some View {
        ZStack {
            Color.monoBg.ignoresSafeArea()
            VStack(spacing: 0) {
                // Logo (yellow rounded square + dark bolt)
                ZStack {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(LinearGradient(colors: [.monoAccent2, .monoAccentDk],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.monoOnAccent)
                }
                .frame(width: 66, height: 66)
                .padding(.bottom, 10)

                Text("Booster Pro")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.bottom, 34)

                Text("Enter activation code")
                    .font(.system(size: 23, weight: .bold))
                    .foregroundColor(.white)
                Text("Ye sirf pehli baar poochha jata hai.")
                    .font(.system(size: 14))
                    .foregroundColor(.monoMuted)
                    .padding(.top, 7)
                    .padding(.bottom, 28)

                TextField("Activation code", text: $entry)
                    .textInputAutocapitalization(.characters)
                    .disableAutocorrection(true)
                    .foregroundColor(.white)
                    .font(.system(size: 16))
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Color.monoCard))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.monoBorder, lineWidth: 1))

                if !message.isEmpty {
                    Text(message)
                        .font(.system(size: 14))
                        .foregroundColor(.monoRed)
                        .multilineTextAlignment(.center)
                        .padding(.top, 12)
                }

                Button(action: activate) {
                    Text(busy ? "PLEASE WAIT…" : "ACTIVATE")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.monoOnAccent)
                        .frame(maxWidth: .infinity, minHeight: 58)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(LinearGradient(colors: [.monoAccent2, .monoAccent],
                                                     startPoint: .leading, endPoint: .trailing)))
                }
                .disabled(busy)
                .padding(.top, 22)
            }
            .padding(26)
        }
    }

    private func activate() {
        guard !busy else { return }
        let code = entry.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !code.isEmpty else { message = "Code likhein"; return }
        busy = true
        message = ""
        License.shared.activate(code: code) { ok, err in
            if ok {
                onUnlock()
            } else {
                busy = false
                message = human(err)
            }
        }
    }

    private func human(_ err: String?) -> String {
        switch err {
        case "invalid_code": return "Ghalat code. Dobara check karein."
        case "code_used_on_other_device": return "Ye code pehle se kisi aur device par chal raha hai."
        case "blacklisted": return "Ye code band kar diya gaya hai. Admin se rabta karein."
        case "device_mismatch": return "Ye code is device par valid nahi raha."
        case "bad_token": return "Session expire ho gaya. Dobara activate karein."
        case "network", .none: return "Internet nahi mila. Connection check karke dobara try karein."
        case "unauthorized": return "App version ghalat. Latest app install karein."
        default: return "Error: \(err ?? "")"
        }
    }
}
