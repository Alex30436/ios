import SwiftUI

struct ContentView: View {
    @State private var screenTimeMinutes: String = ""
    @State private var dailyGoalMinutes: Double = 90

    private var screenTimeValue: Double? {
        Double(screenTimeMinutes)
    }

    private var message: String {
        guard let minutes = screenTimeValue else {
            return "Введите количество минут, и я поддержу вас!"
        }

        if minutes <= dailyGoalMinutes {
            return "Отличная работа! Вы держите экранное время под контролем."
        }

        let extraMinutes = Int(minutes - dailyGoalMinutes)
        return "Хорошая попытка! Сегодня на \(extraMinutes) мин. больше нормы. Завтра получится лучше!"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Похвала за меньшее экранное время")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Сколько минут в экранном времени сегодня?")
                        .font(.headline)

                    TextField("Например, 75", text: $screenTimeMinutes)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Цель по экранному времени: \(Int(dailyGoalMinutes)) мин")
                        .font(.headline)

                    Slider(value: $dailyGoalMinutes, in: 30...180, step: 5)
                }

                Text(message)
                    .font(.title3)
                    .foregroundStyle(.primary)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                Spacer()
            }
            .padding()
            .navigationTitle("Экранное время")
        }
    }
}

#Preview {
    ContentView()
}
