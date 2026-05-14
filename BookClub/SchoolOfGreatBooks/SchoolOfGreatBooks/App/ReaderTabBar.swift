import SwiftUI

// Таб-бар читателя. Порядок зафиксирован DESIGN.md (Layout):
// Главная · Группа · Видео · События · Профиль.
// Активный таб — ochre tint (через .tint в AppRoot).
struct ReaderTabBar: View {
    @State private var selection: Tab = .home

    enum Tab: Hashable { case home, group, video, events, profile }

    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem {
                    Label("Главная", systemImage: "house")
                }
                .tag(Tab.home)

            GroupView()
                .tabItem {
                    Label("Группа", systemImage: "person.2")
                }
                .tag(Tab.group)

            VideoLibraryView()
                .tabItem {
                    Label("Видео", systemImage: "play.rectangle")
                }
                .tag(Tab.video)

            EventsView()
                .tabItem {
                    Label("События", systemImage: "calendar")
                }
                .tag(Tab.events)

            ProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
                .tag(Tab.profile)
        }
    }
}

#Preview {
    ReaderTabBar()
        .environment(AuthState())
        .tint(.ochre)
}
