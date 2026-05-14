import SwiftUI

// Заглушка состояния авторизации. v1: просто bool.
// В этап 2 заменим на реальный SiwA + бэкенд-сессию.
@Observable
final class AuthState {
    enum Stage {
        case guest          // непрошедший вход — гость с landing'ом
        case signingIn      // открыт SiwA-экран
        case authenticated  // авторизован, видит таб-бар читателя
    }

    var stage: Stage = .guest

    func startSignIn() { stage = .signingIn }
    func cancelSignIn() { stage = .guest }
    func completeSignIn() { stage = .authenticated }
    func signOut() { stage = .guest }
}
