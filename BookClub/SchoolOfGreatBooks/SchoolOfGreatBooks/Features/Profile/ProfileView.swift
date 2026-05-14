import SwiftUI

// Профиль читателя. v1: имя, городская привязка (поле «Мой город» по §5.10 этап 1),
// контактный email, история программ, настройки уведомлений, удалить аккаунт.
struct ProfileView: View {
    @Environment(AuthState.self) private var auth
    private let user = MockData.currentUser
    @State private var showDeleteAlert = false
    @State private var notificationsEnabled = true
    @State private var meetingReminderEnabled = true
    @State private var newCohortEnabled = true

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    header
                    SectionDivider()
                    accountSection
                    SectionDivider()
                    notificationSection
                    SectionDivider()
                    history
                    SectionDivider()
                    dangerSection
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.lg)
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("Профиль")
            .navigationBarTitleDisplayMode(.large)
            .alert("Удалить аккаунт?", isPresented: $showDeleteAlert) {
                Button("Удалить", role: .destructive) {
                    auth.signOut()
                }
                Button("Отмена", role: .cancel) {}
            } message: {
                Text("Через 30 дней мы окончательно удалим вашу учётную запись. До этого вы можете отменить удаление, заново войдя в приложение.")
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Circle()
                .fill(Color.paperDeep)
                .frame(width: 72, height: 72)
                .overlay(
                    Text(String(user.displayName.prefix(1)))
                        .font(Typography.title(28))
                        .foregroundStyle(Color.ink)
                )
            Text(user.displayName)
                .font(Typography.display(28))
                .foregroundStyle(Color.ink)
            if let city = user.cityName {
                HStack(spacing: Space.xs) {
                    Image(systemName: "mappin")
                        .foregroundStyle(Color.ochre)
                    Text(city)
                        .font(Typography.body(14))
                        .foregroundStyle(Color.inkMuted)
                }
            }
        }
    }

    private var accountSection: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Аккаунт")
            CartoucheCard {
                VStack(spacing: Space.sm) {
                    row("Email для входа", value: user.primaryEmail, valueFont: Typography.mono(13))
                    HairlineRule()
                    row("Контактный email", value: user.contactEmail ?? "не указан")
                    HairlineRule()
                    row("Город", value: user.cityName ?? "не указан")
                }
            }
        }
    }

    private var notificationSection: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Уведомления")
            CartoucheCard {
                VStack(spacing: Space.sm) {
                    Toggle("Уведомления приложения", isOn: $notificationsEnabled)
                        .tint(.ochre)
                        .font(Typography.body(15))
                    HairlineRule()
                    Toggle("Напоминания о встречах группы", isOn: $meetingReminderEnabled)
                        .tint(.ochre)
                        .font(Typography.body(15))
                        .disabled(!notificationsEnabled)
                    HairlineRule()
                    Toggle("Новые наборы в группы", isOn: $newCohortEnabled)
                        .tint(.ochre)
                        .font(Typography.body(15))
                        .disabled(!notificationsEnabled)
                }
            }
        }
    }

    private var history: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Программы")
            if let active = user.activeMembership {
                CartoucheCard {
                    VStack(alignment: .leading, spacing: Space.xs) {
                        HStack(spacing: Space.xs) {
                            Chip(label: "Сейчас", style: .accent)
                            Chip(label: "\(active.programYear) год")
                        }
                        Text(active.title)
                            .font(Typography.title(17))
                            .foregroundStyle(Color.ink)
                        Text("Помощник — \(active.mentor.name)")
                            .font(Typography.body(14))
                            .foregroundStyle(Color.inkMuted)
                    }
                }
            }
            if user.completedPrograms.isEmpty {
                Text("Завершённых программ пока нет.")
                    .font(Typography.body(14))
                    .foregroundStyle(Color.inkFaint)
            }
        }
    }

    private var dangerSection: some View {
        VStack(spacing: Space.sm) {
            Button("Выйти") { auth.signOut() }
                .buttonStyle(.secondaryAtlas)
            Button("Удалить аккаунт") { showDeleteAlert = true }
                .buttonStyle(.tertiaryAtlas)
                .foregroundStyle(Color.garnet)
        }
    }

    private func row(_ label: String, value: String, valueFont: Font = Typography.body(15)) -> some View {
        HStack(alignment: .firstTextBaseline) {
            Text(label)
                .font(Typography.body(15))
                .foregroundStyle(Color.ink)
            Spacer()
            Text(value)
                .font(valueFont)
                .foregroundStyle(Color.inkMuted)
                .lineLimit(1)
                .truncationMode(.middle)
        }
    }
}

#Preview {
    ProfileView().environment(AuthState())
}
