import SwiftUI

// «Моя группа». Если активной нет — показываем приглашение выбрать помощника.
struct GroupView: View {
    private let user = MockData.currentUser

    var body: some View {
        NavigationStack {
            Group {
                if let group = user.activeMembership {
                    activeGroup(group)
                } else {
                    emptyState
                }
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("Моя группа")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func activeGroup(_ group: MockGroup) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                groupHeader(group)
                SectionDivider()
                meetings
                SectionDivider()
                composition(group)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
        }
    }

    private func groupHeader(_ group: MockGroup) -> some View {
        CartoucheCard {
            VStack(alignment: .leading, spacing: Space.sm) {
                HStack(spacing: Space.xs) {
                    Chip(label: "\(group.programYear) год", style: .accent)
                    Chip(label: group.format.rawValue)
                    if let city = group.city { Chip(label: city) }
                }
                Text(group.title)
                    .font(Typography.title(22))
                    .foregroundStyle(Color.ink)
                Text("Помощник — \(group.mentor.name)")
                    .font(Typography.bodyItalic(15))
                    .foregroundStyle(Color.ochre)
                Text("Встречи: \(group.meetingDays)")
                    .font(Typography.body(14))
                    .foregroundStyle(Color.inkMuted)
            }
        }
    }

    private var meetings: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            EyebrowLabel(text: "Ближайшие встречи")
            ForEach(MockData.meetings) { m in
                CartoucheCard {
                    HStack(alignment: .top, spacing: Space.md) {
                        EventDateBadge(day: m.date.dayInMonth, monthAbbr: m.date.monthAbbrRu)
                        VStack(alignment: .leading, spacing: Space.xs) {
                            Text(m.topic)
                                .font(Typography.title(17))
                                .foregroundStyle(Color.ink)
                            Text(m.reading)
                                .font(Typography.body(14))
                                .foregroundStyle(Color.inkMuted)
                                .fixedSize(horizontal: false, vertical: true)
                            HStack(spacing: Space.xs) {
                                Image(systemName: "mappin.and.ellipse")
                                    .foregroundStyle(Color.inkFaint)
                                Text(m.location)
                                    .font(Typography.body(13))
                                    .foregroundStyle(Color.inkMuted)
                            }
                        }
                    }
                }
            }
        }
    }

    private func composition(_ group: MockGroup) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Состав группы")
            CartoucheCard {
                VStack(spacing: Space.xs) {
                    HStack {
                        Text("Места")
                            .font(Typography.body(15))
                            .foregroundStyle(Color.ink)
                        Spacer()
                        Text("\(group.seatsTaken) из \(group.seatsTotal)")
                            .font(Typography.tabular(15))
                            .foregroundStyle(Color.inkMuted)
                    }
                    HairlineRule()
                    HStack {
                        Text("Помощник")
                            .font(Typography.body(15))
                            .foregroundStyle(Color.ink)
                        Spacer()
                        Text(group.mentor.name)
                            .font(Typography.body(15))
                            .foregroundStyle(Color.inkMuted)
                    }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: Space.md) {
            CompassRoseMark(size: 26)
            Text("Вы пока не в группе")
                .font(Typography.title(22))
                .foregroundStyle(Color.ink)
            Text("Выберите помощника и подайте заявку — он рассмотрит её в ближайшее время.")
                .font(Typography.body(15))
                .foregroundStyle(Color.inkMuted)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Space.lg)
            NavigationLink {
                MentorListView()
            } label: {
                Text("Выбрать помощника")
            }
            .buttonStyle(.primaryAtlas)
            .padding(.horizontal, Space.lg)
        }
        .padding(.vertical, Space.xxl)
    }
}

#Preview { GroupView() }
