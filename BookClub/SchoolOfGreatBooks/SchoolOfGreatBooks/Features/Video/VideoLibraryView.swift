import SwiftUI

// Видеотека: открытые и закрытые видео в одном списке.
// Закрытые открываются на экран Apple Reader Rule 3.1.1 без CTA на оплату.
struct VideoLibraryView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    intro
                    SectionDivider()
                    list
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.lg)
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("Видео")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: MockVideo.self) { v in
                VideoCardView(video: v)
            }
        }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            EyebrowLabel(text: "Лекции и разговоры")
            Text("Открытые лекции — для всех, лекции к программам — для участников соответствующего года.")
                .font(Typography.body(15))
                .foregroundStyle(Color.inkMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var list: some View {
        VStack(spacing: Space.md) {
            ForEach(MockData.videos) { v in
                NavigationLink(value: v) {
                    VideoRow(video: v)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct VideoRow: View {
    let video: MockVideo

    var body: some View {
        CartoucheCard {
            HStack(alignment: .top, spacing: Space.md) {
                cover
                VStack(alignment: .leading, spacing: Space.xs) {
                    HStack(spacing: Space.xs) {
                        if video.access == .restricted {
                            Chip(label: "Для участников", style: .accent)
                        } else {
                            Chip(label: "Открыто")
                        }
                        if let y = video.programYear {
                            Chip(label: "\(y) год")
                        }
                    }
                    Text(video.title)
                        .font(Typography.bodyItalic(17))
                        .foregroundStyle(Color.ink)
                    Text(video.speaker)
                        .font(Typography.body(13))
                        .foregroundStyle(Color.inkMuted)
                    Text("\(video.durationMinutes) мин")
                        .font(Typography.tabular(12))
                        .foregroundStyle(Color.inkFaint)
                }
                Spacer()
            }
        }
    }

    private var cover: some View {
        ZStack {
            RoundedRectangle(cornerRadius: Radius.cover)
                .fill(Color.paperDeep)
            Image(systemName: "book.closed")
                .font(.system(size: 22))
                .foregroundStyle(Color.inkFaint)
        }
        .frame(width: 64, height: 84)
    }
}

#Preview { VideoLibraryView() }
