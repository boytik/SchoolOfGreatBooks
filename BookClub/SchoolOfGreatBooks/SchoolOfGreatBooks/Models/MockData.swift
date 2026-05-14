import Foundation

// Заглушечные модели для v1. Только то, что нужно UI; никаких сетевых вызовов.
// Когда подключим бэкенд, эти типы заменим/расширим до доменных моделей по ТЗ §1.1.

struct MockProgram: Identifiable, Hashable {
    let id = UUID()
    let year: Int          // 1, 2, 3
    let title: String
    let subtitle: String   // авторы / тематика
    let description: String
}

struct MockMentor: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let bio: String
    let cityHint: String?
}

struct MockGroup: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let programYear: Int
    let mentor: MockMentor
    let format: Format
    let city: String?
    let meetingDays: String   // «Чт, 19:00»
    let seatsTotal: Int
    let seatsTaken: Int
    let isRecruiting: Bool

    enum Format: String, Hashable { case online = "Онлайн", offline = "Офлайн", hybrid = "Гибрид" }
}

struct MockMeeting: Identifiable, Hashable {
    let id = UUID()
    let date: Date
    let durationMinutes: Int
    let topic: String
    let reading: String
    let location: String     // место или ссылка
}

struct MockVideo: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let speaker: String
    let durationMinutes: Int
    let programYear: Int?
    let access: Access
    let summary: String

    enum Access: Hashable { case open, restricted }
}

struct MockEvent: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let date: Date
    let durationMinutes: Int
    let format: MockGroup.Format
    let city: String?
    let summary: String
    let isUpcoming: Bool
}

struct MockNews: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let body: String
    let publishedAt: Date
}

struct MockUser {
    let displayName: String
    let primaryEmail: String        // может быть private relay
    let contactEmail: String?
    let cityName: String?
    let activeMembership: MockGroup?
    let completedPrograms: [MockProgram]
}

// MARK: — Demo content (русский, по контексту клуба)

enum MockData {
    static let programs: [MockProgram] = [
        MockProgram(
            year: 1,
            title: "Платон, Аристотель, Августин",
            subtitle: "Античная и раннехристианская мысль",
            description: "Чтение по 30–40 страниц в неделю, мини-лекции, разговоры в малой группе под руководством помощника."
        ),
        MockProgram(
            year: 2,
            title: "Толстой и Достоевский",
            subtitle: "Русский XIX век",
            description: "«Анна Каренина», «Братья Карамазовы», «Записки из подполья». Год медленного чтения."
        ),
        MockProgram(
            year: 3,
            title: "Чехов и XX век",
            subtitle: "Короткая форма и драма",
            description: "Сорок рассказов и три пьесы. Темп — рассказ в неделю, пьеса в месяц."
        )
    ]

    static let mentors: [MockMentor] = [
        MockMentor(name: "Анна Левина",   bio: "Филолог, ведёт группу 1 года.", cityHint: "Москва"),
        MockMentor(name: "Сергей Ковалёв", bio: "Историк литературы, ведёт группу 2 года.", cityHint: "Санкт-Петербург"),
        MockMentor(name: "Мария Дроздова", bio: "Преподаватель, онлайн-формат.", cityHint: nil)
    ]

    static let groups: [MockGroup] = [
        MockGroup(title: "Группа №7", programYear: 1, mentor: mentors[0],
                  format: .offline, city: "Москва",
                  meetingDays: "Чт, 19:00",
                  seatsTotal: 12, seatsTaken: 9, isRecruiting: true),
        MockGroup(title: "Группа №3", programYear: 2, mentor: mentors[1],
                  format: .hybrid, city: "Санкт-Петербург",
                  meetingDays: "Вт, 19:30",
                  seatsTotal: 10, seatsTaken: 10, isRecruiting: false),
        MockGroup(title: "Группа №12", programYear: 1, mentor: mentors[2],
                  format: .online, city: nil,
                  meetingDays: "Ср, 20:00",
                  seatsTotal: 12, seatsTaken: 6, isRecruiting: true)
    ]

    static let myGroup: MockGroup = groups[0]

    static let meetings: [MockMeeting] = [
        MockMeeting(
            date: Calendar.current.date(byAdding: .day, value: 3, to: Date())!,
            durationMinutes: 90,
            topic: "Платон. «Государство», книги I–II",
            reading: "Книги I–II целиком; обратите внимание на спор Сократа с Фрасимахом.",
            location: "Покровка, 27, аудитория 4"
        ),
        MockMeeting(
            date: Calendar.current.date(byAdding: .day, value: 10, to: Date())!,
            durationMinutes: 90,
            topic: "Платон. «Государство», книги III–IV",
            reading: "Воспитание стражей, четыре добродетели.",
            location: "Покровка, 27, аудитория 4"
        )
    ]

    static let videos: [MockVideo] = [
        MockVideo(title: "Введение в «Государство» Платона", speaker: "А. Левина",
                  durationMinutes: 42, programYear: 1, access: .open,
                  summary: "Вводная лекция к первому году программы."),
        MockVideo(title: "Тимей и космология Платона", speaker: "С. Ковалёв",
                  durationMinutes: 58, programYear: 1, access: .restricted,
                  summary: "Дополнительная лекция для участников программы 1 года."),
        MockVideo(title: "Августин: исповедь как жанр", speaker: "А. Левина",
                  durationMinutes: 51, programYear: 1, access: .restricted,
                  summary: "Лекция к разделу о раннехристианской мысли."),
        MockVideo(title: "Что такое медленное чтение", speaker: "Школа великих книг",
                  durationMinutes: 19, programYear: nil, access: .open,
                  summary: "О подходе клуба к серьёзному чтению.")
    ]

    static let events: [MockEvent] = [
        MockEvent(
            title: "Большой разговор: «Анна Каренина» сегодня",
            date: Calendar.current.date(byAdding: .day, value: 14, to: Date())!,
            durationMinutes: 120,
            format: .hybrid,
            city: "Москва",
            summary: "Открытая встреча клуба. Вход свободный для участников программ 1–3 года.",
            isUpcoming: true
        ),
        MockEvent(
            title: "Лекция: «Подполье у Достоевского»",
            date: Calendar.current.date(byAdding: .day, value: 28, to: Date())!,
            durationMinutes: 90,
            format: .online,
            city: nil,
            summary: "Сергей Ковалёв о повести «Записки из подполья» и её послевкусии.",
            isUpcoming: true
        ),
        MockEvent(
            title: "Открытие года в Петербурге",
            date: Calendar.current.date(byAdding: .day, value: -21, to: Date())!,
            durationMinutes: 180,
            format: .offline,
            city: "Санкт-Петербург",
            summary: "Прошедшая встреча. Запись доступна участникам.",
            isUpcoming: false
        )
    ]

    static let news: [MockNews] = [
        MockNews(
            title: "Открыт набор на 2-й год",
            body: "Группы Сергея Ковалёва и Марии Дроздовой набирают читателей. Записаться можно через помощников.",
            publishedAt: Calendar.current.date(byAdding: .day, value: -3, to: Date())!
        ),
        MockNews(
            title: "Новая запись лекции",
            body: "Опубликована лекция Анны Левиной «Введение в Государство Платона». Доступна всем.",
            publishedAt: Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        )
    ]

    static let currentUser = MockUser(
        displayName: "Евгений",
        primaryEmail: "abc123@privaterelay.appleid.com",
        contactEmail: "evgenij@example.com",
        cityName: "Москва",
        activeMembership: groups[0],
        completedPrograms: []
    )
}
