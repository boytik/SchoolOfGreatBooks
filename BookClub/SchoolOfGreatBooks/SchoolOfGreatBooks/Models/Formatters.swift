import Foundation

enum DateFormat {
    static let monthAbbrRu: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "LLL"     // «мая», «окт»
        return f
    }()

    static let dayRu: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "d"
        return f
    }()

    static let weekdayTimeRu: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "EEEE, HH:mm"
        return f
    }()

    static let fullDateTimeRu: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "d MMMM, HH:mm"
        return f
    }()

    static let publishedRelative: RelativeDateTimeFormatter = {
        let f = RelativeDateTimeFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.unitsStyle = .full
        return f
    }()
}

extension Date {
    var dayInMonth: Int {
        Calendar.current.component(.day, from: self)
    }

    var monthAbbrRu: String {
        DateFormat.monthAbbrRu.string(from: self)
            .replacingOccurrences(of: ".", with: "")
    }
}
