import SwiftUI

@main
struct MonoInternetApp: App {
    @StateObject private var engine = ReloadEngine()
    @State private var stage: Stage = .splash
    @Environment(\.scenePhase) private var scenePhase

    enum Stage { case splash, password, app }

    var body: some Scene {
        WindowGroup {
            ZStack {
                switch stage {
                case .splash:
                    SplashView().transition(.opacity)
                case .password:
                    PasswordView { withAnimation { stage = .app } }
                        .transition(.opacity)
                case .app:
                    ContentView().environmentObject(engine).transition(.opacity)
                }
            }
            .preferredColorScheme(.dark)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    if License.shared.isActivated {
                        // Re-validate online. Network error = let the user in (grace).
                        License.shared.check { ok, err in
                            withAnimation(.easeInOut(duration: 0.4)) {
                                if ok || !License.isFatal(err) {
                                    stage = .app
                                } else {
                                    License.shared.clear()
                                    stage = .password
                                }
                            }
                        }
                    } else {
                        withAnimation(.easeInOut(duration: 0.4)) { stage = .password }
                    }
                }
            }
        }
        .onChange(of: scenePhase) { phase in
            engine.setPageVisible(phase == .active)
            // Each time the app comes to the front, re-check the license (remote kill).
            if phase == .active, stage == .app, License.shared.isActivated {
                License.shared.check { ok, err in
                    if !ok, License.isFatal(err) {
                        engine.stop()
                        License.shared.clear()
                        withAnimation { stage = .password }
                    }
                }
            }
        }
        .onChange(of: engine.licenseRevoked) { revoked in
            // The booster's own 15-min check found the license blocked while running:
            // return to the activation screen (remote kill, even without re-opening).
            if revoked, stage == .app {
                withAnimation { stage = .password }
            }
        }
    }
}
