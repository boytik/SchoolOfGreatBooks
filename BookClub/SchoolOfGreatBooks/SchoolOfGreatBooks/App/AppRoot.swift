import SwiftUI

struct AppRoot: View {
    @State private var auth = AuthState()

    var body: some View {
        Group {
            switch auth.stage {
            case .guest:
                GuestLandingView()
            case .signingIn:
                SignInView()
            case .authenticated:
                ReaderTabBar()
            }
        }
        .environment(auth)
        .tint(.ochre)
    }
}

#Preview {
    AppRoot()
}
