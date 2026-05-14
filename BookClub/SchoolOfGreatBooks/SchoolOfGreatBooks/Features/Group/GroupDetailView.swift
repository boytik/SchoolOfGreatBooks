import SwiftUI

// Детальный экран группы — куда переходит читатель из MentorListView.
// Кнопка «Записаться в группу» — заглушка (в v2 создаст GroupJoinRequest).
struct GroupDetailView: View {
    let group: MockGroup
    @State private var requested = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                header
                SectionDivider()
                programBlock
                SectionDivider()
                schedule
                SectionDivider()
                action
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle(group.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(spacing: Space.xs) {
                Chip(label: "\(group.programYear) год", style: .accent)
                Chip(label: group.format.rawValue)
                if let city = group.city { Chip(label: city) }
            }
            Text(group.mentor.name)
                .font(Typography.display(28))
                .foregroundStyle(Color.ink)
            Text(group.mentor.bio)
                .font(Typography.body(15))
                .foregroundStyle(Color.inkMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var programBlock: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Программа")
            CartoucheCard {
                Text("Группа читает программу \(group.programYear) года.")
                    .font(Typography.body(15))
                    .foregroundStyle(Color.ink)
            }
        }
    }

    private var schedule: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Расписание")
            CartoucheCard {
                VStack(spacing: Space.sm) {
                    HStack {
                        Text("Встречи")
                            .font(Typography.body(15))
                            .foregroundStyle(Color.ink)
                        Spacer()
                        Text(group.meetingDays)
                            .font(Typography.body(15))
                            .foregroundStyle(Color.inkMuted)
                    }
                    HairlineRule()
                    HStack {
                        Text("Места")
                            .font(Typography.body(15))
                            .foregroundStyle(Color.ink)
                        Spacer()
                        Text("\(group.seatsTaken) из \(group.seatsTotal)")
                            .font(Typography.tabular(15))
                            .foregroundStyle(Color.inkMuted)
                    }
                }
            }
        }
    }

    private var action: some View {
        Group {
            if requested {
                AlertInfoBox {
                    Text("Заявка отправлена. Помощник рассмотрит её в ближайшее время.")
                        .font(Typography.body(15))
                        .foregroundStyle(Color.ink)
                }
            } else {
                Button("Записаться в группу") {
                    requested = true
                }
                .buttonStyle(.primaryAtlas)
                .disabled(!group.isRecruiting || group.seatsTaken >= group.seatsTotal)
            }
        }
    }
}

#Preview {
    NavigationStack { GroupDetailView(group: MockData.groups[0]) }
}
