import SwiftUI
import AuthenticationServices

// Заглушка экрана входа. Реальный SiwA будет на этапе 2 (см. ТЗ §3.2):
// привязка через user_id, опциональный contact_email, удаление аккаунта.
struct SignInView: View {
    @Environment(AuthState.self) private var auth

    var body: some View {
        VStack(spacing: Space.lg) {
            Spacer()

            VStack(spacing: Space.md) {
                CompassRoseMark(size: 24)
                Text("Вход в клуб")
                    .font(Typography.display(32))
                    .foregroundStyle(Color.ink)
                Text("Используйте ваш Apple ID. Никаких паролей и списков рассылок.")
                    .font(Typography.body(15))
                    .foregroundStyle(Color.inkMuted)
                    .multilineTextAlignment(.center)
            }

            Spacer()

            VStack(spacing: Space.sm) {
                SignInWithAppleButton(.signIn,
                    onRequest: { _ in },
                    onCompletion: { _ in
                        // v1: всегда успешный логин для прохода по экранам.
                        auth.completeSignIn()
                    })
                    .signInWithAppleButtonStyle(.black)
                    .frame(height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.button))

                Button("Войти кодом по email") {
                    // v2: email + одноразовый код.
                    auth.completeSignIn()
                }
                .buttonStyle(.secondaryAtlas)

                Button("Отмена") { auth.cancelSignIn() }
                    .buttonStyle(.tertiaryAtlas)
            }
        }
        .padding(.horizontal, Space.xl)
        .padding(.vertical, Space.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.paper.ignoresSafeArea())
    }
}

#Preview {
    SignInView().environment(AuthState())
}
