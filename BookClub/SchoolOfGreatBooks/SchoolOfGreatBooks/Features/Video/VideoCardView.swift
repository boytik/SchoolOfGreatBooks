import SwiftUI

// Карточка видео. Два состояния:
// 1) public ИЛИ есть VideoAccessGrant → кнопка «Смотреть» (плеер — заглушка)
// 2) restricted без доступа → AlertInfoBox с ТОЧНОЙ формулировкой по §3.1 ТЗ
//    «Это видео доступно участникам соответствующей программы»
//    + кнопка «Связаться с координатором клуба» (mailto:/tg://, не deep-link на оплату)
struct VideoCardView: View {
    let video: MockVideo

    // v1: явная заглушка прав. Когда подключим бэкенд — заменим на проверку user_id ↔ VideoAccessGrant.
    private var hasAccess: Bool {
        video.access == .open
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                cover
                meta
                SectionDivider()
                if hasAccess {
                    accessAvailable
                } else {
                    accessRestricted
                }
                SectionDivider()
                summary
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.lg)
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var cover: some View {
        ZStack {
            RoundedRectangle(cornerRadius: Radius.cover)
                .fill(Color.paperDeep)
            VStack(spacing: Space.xs) {
                Image(systemName: "book.closed")
                    .font(.system(size: 40))
                    .foregroundStyle(Color.inkFaint)
                Text("\(video.durationMinutes) мин")
                    .font(Typography.tabular(13))
                    .foregroundStyle(Color.inkFaint)
            }
        }
        .frame(height: 180)
    }

    private var meta: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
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
                .font(Typography.display(26))
                .foregroundStyle(Color.ink)
            Text(video.speaker)
                .font(Typography.bodyItalic(15))
                .foregroundStyle(Color.ochre)
        }
    }

    private var accessAvailable: some View {
        Button {
            // v1: плеер — заглушка. v2: получение подписанной HLS-ссылки + AVPlayer + PiP/AirPlay.
        } label: {
            Label("Смотреть", systemImage: "play.fill")
        }
        .buttonStyle(.primaryAtlas)
    }

    private var accessRestricted: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            AlertInfoBox {
                Text("Это видео доступно участникам соответствующей программы")
                    .font(Typography.body(16))
                    .foregroundStyle(Color.ink)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button {
                // mailto: или tg:// — настроится когда выберем канал координатора.
            } label: {
                Label("Связаться с координатором клуба", systemImage: "envelope")
            }
            .buttonStyle(.primaryAtlas)
        }
    }

    private var summary: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "О лекции")
            Text(video.summary)
                .font(Typography.body(16))
                .foregroundStyle(Color.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview("Открытое") {
    NavigationStack {
        VideoCardView(video: MockData.videos[0])
    }
}

#Preview("Закрытое") {
    NavigationStack {
        VideoCardView(video: MockData.videos[1])
    }
}
