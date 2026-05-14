import SwiftUI

struct EventDetailView: View {
    let event: MockEvent
    @State private var rsvp: RSVP = .none

    enum RSVP { case none, going, interested }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                header
                SectionDivider()
                summary
                SectionDivider()
                rsvpBlock
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: Space.md) {
            EventDateBadge(day: event.date.dayInMonth, monthAbbr: event.date.monthAbbrRu)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(event.title)
                    .font(Typography.display(24))
                    .foregroundStyle(Color.ink)
                HStack(spacing: Space.xs) {
                    Chip(label: event.format.rawValue)
                    if let city = event.city { Chip(label: city) }
                }
                Text(DateFormat.fullDateTimeRu.string(from: event.date))
                    .font(Typography.tabular(13))
                    .foregroundStyle(Color.inkMuted)
            }
        }
    }

    private var summary: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "О событии")
            Text(event.summary)
                .font(Typography.body(16))
                .foregroundStyle(Color.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var rsvpBlock: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Я планирую")
            HStack(spacing: Space.sm) {
                rsvpButton(label: "Пойду", kind: .going)
                rsvpButton(label: "Интересно", kind: .interested)
            }

            if rsvp == .going {
                Text("Спасибо! Мы напомним за день до события.")
                    .font(Typography.body(13))
                    .foregroundStyle(Color.moss)
            }
        }
    }

    @ViewBuilder
    private func rsvpButton(label: String, kind: RSVP) -> some View {
        let action: () -> Void = { rsvp = (rsvp == kind) ? .none : kind }
        if rsvp == kind {
            Button(label, action: action).buttonStyle(.primaryAtlas)
        } else {
            Button(label, action: action).buttonStyle(.secondaryAtlas)
        }
    }
}

#Preview {
    NavigationStack { EventDetailView(event: MockData.events[0]) }
}
