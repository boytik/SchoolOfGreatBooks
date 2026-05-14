import SwiftUI

// Заявка на ознакомительную встречу. ТЗ §5.1.2, AC образец 4.3.
// v1: только UI, отправка — заглушка.
struct IntroRequestFormView: View {
    enum ContactKind: String, CaseIterable, Identifiable {
        case email = "Email"
        case phone = "Телефон"
        case telegram = "Telegram"
        case whatsapp = "WhatsApp"
        var id: String { rawValue }
    }

    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var contactKind: ContactKind = .email
    @State private var contactValue = ""
    @State private var message = ""
    @State private var didSubmit = false

    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !contactValue.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.paper.ignoresSafeArea()
                if didSubmit {
                    thanks
                } else {
                    form
                }
            }
            .navigationTitle("Знакомство с клубом")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Закрыть") { dismiss() }
                        .foregroundStyle(Color.ochre)
                }
            }
        }
    }

    private var form: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                Text("Расскажите немного о себе — координатор клуба свяжется с вами в течение двух рабочих дней.")
                    .font(Typography.body(15))
                    .foregroundStyle(Color.inkMuted)
                    .fixedSize(horizontal: false, vertical: true)

                FormFieldGroup(label: "Имя") {
                    TextField("Как к вам обращаться", text: $name)
                        .textFieldStyle(.plain)
                        .padding(Space.sm)
                        .background(RoundedRectangle(cornerRadius: Radius.input).fill(Color.paperSurface))
                        .overlay(RoundedRectangle(cornerRadius: Radius.input).strokeBorder(Color.rule))
                }

                FormFieldGroup(label: "Способ связи") {
                    VStack(spacing: Space.xs) {
                        Picker("", selection: $contactKind) {
                            ForEach(ContactKind.allCases) { kind in
                                Text(kind.rawValue).tag(kind)
                            }
                        }
                        .pickerStyle(.segmented)

                        TextField(placeholder, text: $contactValue)
                            .textInputAutocapitalization(.never)
                            .keyboardType(contactKind == .phone ? .phonePad : .default)
                            .textFieldStyle(.plain)
                            .padding(Space.sm)
                            .background(RoundedRectangle(cornerRadius: Radius.input).fill(Color.paperSurface))
                            .overlay(RoundedRectangle(cornerRadius: Radius.input).strokeBorder(Color.rule))
                    }
                }

                FormFieldGroup(label: "О себе (необязательно)") {
                    TextEditor(text: $message)
                        .frame(minHeight: 100)
                        .scrollContentBackground(.hidden)
                        .padding(Space.xs)
                        .background(RoundedRectangle(cornerRadius: Radius.input).fill(Color.paperSurface))
                        .overlay(RoundedRectangle(cornerRadius: Radius.input).strokeBorder(Color.rule))
                }

                Button("Отправить заявку") {
                    didSubmit = true
                }
                .buttonStyle(.primaryAtlas)
                .disabled(!isValid)
                .opacity(isValid ? 1 : 0.5)
            }
            .padding(Space.lg)
        }
    }

    private var thanks: some View {
        VStack(spacing: Space.md) {
            CompassRoseMark(size: 28)
            Text("Спасибо!")
                .font(Typography.display(32))
                .foregroundStyle(Color.ink)
            Text("Координатор клуба свяжется с вами в течение двух рабочих дней.")
                .font(Typography.body(16))
                .foregroundStyle(Color.inkMuted)
                .multilineTextAlignment(.center)
            Button("Вернуться") { dismiss() }
                .buttonStyle(.secondaryAtlas)
                .padding(.top, Space.md)
        }
        .padding(Space.xl)
    }

    private var placeholder: String {
        switch contactKind {
        case .email: return "name@example.com"
        case .phone: return "+7 999 000 00 00"
        case .telegram: return "@nickname"
        case .whatsapp: return "+7 999 000 00 00"
        }
    }
}

private struct FormFieldGroup<Content: View>: View {
    let label: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            EyebrowLabel(text: label)
            content
        }
    }
}

#Preview {
    IntroRequestFormView()
}
