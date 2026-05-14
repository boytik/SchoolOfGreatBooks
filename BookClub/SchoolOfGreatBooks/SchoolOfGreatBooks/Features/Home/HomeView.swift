import SwiftUI

// Главная читателя. Hero, программы клуба, новости.
struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    hero
                    SectionDivider()
                    programs
                    SectionDivider()
                    news
                }
                .padding(.horizontal, Space.lg)
                .padding(.vertical, Space.xl)
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("")
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            EyebrowLabel(text: "Школа великих книг")
            Text("Чтение длиной в год.")
                .font(Typography.display(36))
                .foregroundStyle(Color.ink)
        }
    }

    private var programs: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(alignment: .firstTextBaseline) {
                EyebrowLabel(text: "Программы клуба")
                Spacer()
                CompassRoseMark(size: 14)
            }

            ForEach(MockData.programs) { program in
                NavigationLink(value: program) {
                    ProgramRow(program: program)
                }
                .buttonStyle(.plain)
            }
        }
        .navigationDestination(for: MockProgram.self) { p in
            ProgramDetailStub(program: p)
        }
    }

    private var news: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            EyebrowLabel(text: "Новости")
            ForEach(MockData.news) { item in
                CartoucheCard {
                    VStack(alignment: .leading, spacing: Space.xs) {
                        Text(item.title)
                            .font(Typography.title(18))
                            .foregroundStyle(Color.ink)
                        Text(item.body)
                            .font(Typography.body(15))
                            .foregroundStyle(Color.inkMuted)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }
}

private struct ProgramRow: View {
    let program: MockProgram

    var body: some View {
        CartoucheCard {
            HStack(alignment: .top, spacing: Space.md) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(program.year)")
                        .font(Typography.eventDay())
                        .foregroundStyle(Color.ochre)
                    Text("ГОД")
                        .font(Typography.eyebrow())
                        .tracking(2.0)
                        .foregroundStyle(Color.inkMuted)
                }
                .frame(width: 56)

                VStack(alignment: .leading, spacing: Space.xs) {
                    Text(program.title)
                        .font(Typography.title(18))
                        .foregroundStyle(Color.ink)
                    Text(program.subtitle)
                        .font(Typography.body(14))
                        .foregroundStyle(Color.inkMuted)
                }
                Spacer()
            }
        }
    }
}

private struct ProgramDetailStub: View {
    let program: MockProgram

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.md) {
                EyebrowLabel(text: "\(program.year) год")
                Text(program.title)
                    .font(Typography.display(28))
                    .foregroundStyle(Color.ink)
                Text(program.subtitle)
                    .font(Typography.bodyItalic(17))
                    .foregroundStyle(Color.ochre)
                SectionDivider()
                Text(program.description)
                    .font(Typography.body(16))
                    .foregroundStyle(Color.ink)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.xl)
        }
        .background(Color.paper.ignoresSafeArea())
        .navigationTitle(program.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    HomeView()
}
