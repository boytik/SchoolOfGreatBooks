import SwiftUI

// Гостевой стартовый экран. По §3.1 ТЗ и Apple Reader Rule 3.1.1 — БЕЗ упоминаний цены,
// без коммерческих CTA. Только содержательное описание клуба и две точки входа:
// «Записаться на ознакомительную встречу» и «Войти».
struct GuestLandingView: View {
    @Environment(AuthState.self) private var auth
    @State private var showIntroForm = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    hero
                    SectionDivider()
                    aboutClub
                    SectionDivider()
                    callToAction
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.xl)
            }
            .background(Color.paper.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .sheet(isPresented: $showIntroForm) {
                IntroRequestFormView()
            }
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            CompassRoseMark(size: 22)
            Text("Школа\nвеликих книг")
                .font(Typography.display(48))
                .foregroundStyle(Color.ink)
                .lineSpacing(2)
            Text("Многолетние программы серьёзного чтения в малых группах под руководством помощника.")
                .font(Typography.body(17))
                .foregroundStyle(Color.inkMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, Space.xl)
    }

    private var aboutClub: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "О клубе")
            Text("Платон, Августин, Толстой, Достоевский, Чехов — мы читаем вместе по году каждое произведение, разговариваем в небольшой группе и встречаемся на «Больших разговорах».")
                .font(Typography.body(16))
                .foregroundStyle(Color.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var callToAction: some View {
        VStack(spacing: Space.sm) {
            Button("Записаться на ознакомительную встречу") {
                showIntroForm = true
            }
            .buttonStyle(.primaryAtlas)

            Button("Войти") {
                auth.startSignIn()
            }
            .buttonStyle(.secondaryAtlas)
        }
    }
}

#Preview("Гость") {
    GuestLandingView()
        .environment(AuthState())
}
