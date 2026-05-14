import SwiftUI

// Список помощников с открытыми группами. ТЗ §5.2.3 / AC образец 4.4.
// v1: фильтры — UI, без реальной фильтрации; кнопка «Записаться» — заглушка.
struct MentorListView: View {
    @State private var programFilter: Int? = nil
    @State private var formatFilter: MockGroup.Format? = nil

    var filteredGroups: [MockGroup] {
        MockData.groups
            .filter(\.isRecruiting)
            .filter { programFilter == nil || $0.programYear == programFilter }
            .filter { formatFilter == nil || $0.format == formatFilter }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                filters
                SectionDivider()
                if filteredGroups.isEmpty {
                    emptyState
                } else {
                    list
                }
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle("Выбрать помощника")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: MockGroup.self) { g in
            GroupDetailView(group: g)
        }
    }

    private var filters: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Программа")
            HStack(spacing: Space.xs) {
                filterChip(label: "Все", active: programFilter == nil) { programFilter = nil }
                ForEach([1, 2, 3], id: \.self) { y in
                    filterChip(label: "\(y) год", active: programFilter == y) { programFilter = y }
                }
            }

            EyebrowLabel(text: "Формат")
            HStack(spacing: Space.xs) {
                filterChip(label: "Все", active: formatFilter == nil) { formatFilter = nil }
                ForEach([MockGroup.Format.online, .offline, .hybrid], id: \.self) { f in
                    filterChip(label: f.rawValue, active: formatFilter == f) { formatFilter = f }
                }
            }
        }
    }

    private func filterChip(label: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Chip(label: label, style: active ? .accent : .quiet)
        }
        .buttonStyle(.plain)
    }

    private var list: some View {
        VStack(spacing: Space.md) {
            ForEach(filteredGroups) { group in
                NavigationLink(value: group) {
                    MentorRow(group: group)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: Space.sm) {
            CompassRoseMark(size: 22)
            Text("Сейчас нет открытых наборов")
                .font(Typography.title(18))
                .foregroundStyle(Color.ink)
            Text("Подпишитесь на уведомления, и мы напишем, когда откроется набор.")
                .font(Typography.body(14))
                .foregroundStyle(Color.inkMuted)
                .multilineTextAlignment(.center)
        }
        .padding(Space.xl)
    }
}

private struct MentorRow: View {
    let group: MockGroup

    var body: some View {
        CartoucheCard {
            VStack(alignment: .leading, spacing: Space.sm) {
                HStack(spacing: Space.sm) {
                    Circle()
                        .fill(Color.paperDeep)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Text(String(group.mentor.name.prefix(1)))
                                .font(Typography.title(18))
                                .foregroundStyle(Color.ink)
                        )
                    VStack(alignment: .leading, spacing: 2) {
                        Text(group.mentor.name)
                            .font(Typography.title(17))
                            .foregroundStyle(Color.ink)
                        Text(group.mentor.bio)
                            .font(Typography.body(13))
                            .foregroundStyle(Color.inkMuted)
                    }
                }
                HairlineRule()
                HStack(spacing: Space.xs) {
                    Chip(label: "\(group.programYear) год", style: .accent)
                    Chip(label: group.format.rawValue)
                    if let city = group.city { Chip(label: city) }
                }
                HStack {
                    Text(group.meetingDays)
                        .font(Typography.body(13))
                        .foregroundStyle(Color.inkMuted)
                    Spacer()
                    Text("\(group.seatsTotal - group.seatsTaken) мест свободно")
                        .font(Typography.tabular(13))
                        .foregroundStyle(Color.inkFaint)
                }
            }
        }
    }
}

#Preview {
    NavigationStack { MentorListView() }
}
