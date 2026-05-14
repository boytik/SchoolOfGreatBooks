import SwiftUI

struct EventsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    upcoming
                    SectionDivider()
                    past
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.lg)
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("События")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: MockEvent.self) { e in
                EventDetailView(event: e)
            }
        }
    }

    private var upcoming: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            EyebrowLabel(text: "Большие разговоры")
            ForEach(MockData.events.filter(\.isUpcoming)) { event in
                NavigationLink(value: event) {
                    EventRow(event: event)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var past: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            EyebrowLabel(text: "Прошедшие")
            ForEach(MockData.events.filter { !$0.isUpcoming }) { event in
                NavigationLink(value: event) {
                    EventRow(event: event)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct EventRow: View {
    let event: MockEvent

    var body: some View {
        CartoucheCard {
            HStack(alignment: .top, spacing: Space.md) {
                EventDateBadge(day: event.date.dayInMonth, monthAbbr: event.date.monthAbbrRu)
                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(event.title)
                        .font(Typography.bodyItalic(17))
                        .foregroundStyle(Color.ink)
                    HStack(spacing: Space.xs) {
                        Chip(label: event.format.rawValue)
                        if let city = event.city { Chip(label: city) }
                    }
                    Text(DateFormat.fullDateTimeRu.string(from: event.date))
                        .font(Typography.tabular(13))
                        .foregroundStyle(Color.inkFaint)
                }
                Spacer()
            }
        }
    }
}

#Preview { EventsView() }
